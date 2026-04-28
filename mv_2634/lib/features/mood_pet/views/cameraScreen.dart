import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:camera/camera.dart';
import 'package:mv_2634/features/media/views/media_preview_screen.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import 'package:mv_2634/widgets/common/app_top_bar.dart';
import 'package:mv_2634/core/constant/variable_environment.dart';
import 'package:mv_2634/widgets/common/custom_snackbar.dart';
import 'package:image_picker/image_picker.dart';
import 'package:responsive_builder/responsive_builder.dart';

import '../../../core/theme/theme.dart';
import '../model/moodResponse.dart';
import '../widgets/camera_widgets.dart';

class CameraScreen extends StatefulWidget {
  final int currentIndex;
  final int tabIndex;
  final VoidCallback? onPermissionDenied;
  const CameraScreen({
    super.key,
    required this.currentIndex,
    required this.tabIndex,
    this.onPermissionDenied,
  });

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen>
    with WidgetsBindingObserver {
  final String _apiKey = VariableEnvironment.apiKeyGemini;
  final String _apiUrl = VariableEnvironment.baseUrlGemini;
  bool _hasCameraAccess = false;
  bool _frontCamera = false;
  List<CameraDescription> _cameras = [];
  CameraController? _controller;
  bool _isInitializing = false;
  bool _isCapturing = false;
  String? _cameraError;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _requestCameraPermission();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _disposeController();
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant CameraScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    final becameActive =
        widget.currentIndex == widget.tabIndex &&
        oldWidget.currentIndex != widget.currentIndex;
    if (becameActive) {
      _requestCameraPermission();
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshPermission();
    }
  }

  Future<void> _requestCameraPermission() async {
    final status = await Permission.camera.request();
    _setCameraAccess(status);
    if (status.isGranted || status.isLimited) {
      await _ensureCameraReady();
    } else {
      await _disposeController();
      _returnToHomeIfDenied();
    }
  }

  Future<void> _refreshPermission() async {
    final status = await Permission.camera.status;
    _setCameraAccess(status);
    if (status.isGranted || status.isLimited) {
      await _ensureCameraReady();
    } else {
      await _disposeController();
      _returnToHomeIfDenied();
    }
  }

  void _setCameraAccess(PermissionStatus status) {
    if (!mounted) return;
    setState(() {
      _hasCameraAccess = status.isGranted || status.isLimited;
    });
  }

  void _returnToHomeIfDenied() {
    if (!mounted) return;
    if (_hasCameraAccess) return;
    widget.onPermissionDenied?.call();
  }

  Future<void> _ensureCameraReady() async {
    if (_isInitializing) return;
    if (_controller != null && _controller!.value.isInitialized) return;
    setState(() {
      _isInitializing = true;
      _cameraError = null;
    });

    try {
      _cameras = await availableCameras();
      if (_cameras.isEmpty) {
        throw CameraException('no_camera', 'No camera available');
      }
      await _initializeCamera(_frontCamera);
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _cameraError = error.toString();
      });
      _showError(error.toString());
    } finally {
      if (mounted) {
        setState(() => _isInitializing = false);
      }
    }
  }

  Future<void> _initializeCamera(bool frontCamera) async {
    final target = _pickCamera(frontCamera) ?? _cameras.first;
    final nextController = CameraController(
      target,
      ResolutionPreset.high,
      enableAudio: false,
    );

    try {
      await nextController.initialize();
      if (!mounted) {
        await nextController.dispose();
        return;
      }
      await _disposeController();
      setState(() => _controller = nextController);
    } catch (error) {
      await nextController.dispose();
      _showError(error.toString());
      rethrow;
    }
  }

  CameraDescription? _pickCamera(bool frontCamera) {
    final direction = frontCamera
        ? CameraLensDirection.front
        : CameraLensDirection.back;
    for (final camera in _cameras) {
      if (camera.lensDirection == direction) {
        return camera;
      }
    }
    return null;
  }

  Future<void> _disposeController() async {
    final current = _controller;
    _controller = null;
    if (current != null) {
      await current.dispose();
    }
  }

  Future<void> _onCapture() async {
    if (_isCapturing || !_hasCameraAccess) {
      HapticFeedback.selectionClick();
      return;
    }

    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      HapticFeedback.selectionClick();
      return;
    }

    setState(() => _isCapturing = true);
    HapticFeedback.mediumImpact();

    try {
      final file = await controller.takePicture();
      final bytes = await File(file.path).readAsBytes();
      final imageBase64 = base64Encode(bytes);
      await File(file.path).delete();
      final moodResponse = await _callGeminiMoodApi(imageBase64);
      if (!mounted || moodResponse == null) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => MediaPreviewScreen(
            type: 'mood',
            moodText: moodResponse.text,
            movieGenreId: moodResponse.movieGenreId,
            tvGenreId: moodResponse.tvGenreId,
          ),
        ),
      );
    } catch (error) {
      if (mounted) {
        HapticFeedback.selectionClick();
        _showError(error.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _isCapturing = false);
      }
    }
  }

  Future<void> _onPickFromGallery() async {
    if (_isCapturing) return;
    final imagePicker = ImagePicker();
    final pickedFile = await imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 90,
    );
    if (pickedFile == null) return;

    setState(() => _isCapturing = true);
    HapticFeedback.mediumImpact();

    try {
      final bytes = await pickedFile.readAsBytes();
      final imageBase64 = base64Encode(bytes);
      final moodResponse = await _callGeminiMoodApi(imageBase64);
      if (!mounted || moodResponse == null) return;
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => MediaPreviewScreen(
            type: 'mood',
            moodText: moodResponse.text,
            movieGenreId: moodResponse.movieGenreId,
            tvGenreId: moodResponse.tvGenreId,
          ),
        ),
      );
    } catch (error) {
      if (mounted) {
        HapticFeedback.selectionClick();
        _showError(error.toString());
      }
    } finally {
      if (mounted) {
        setState(() => _isCapturing = false);
      }
    }
  }

  Future<MoodResponse?> _callGeminiMoodApi(String imageBase64) async {
    final response = await http.post(
      Uri.parse(_apiUrl),
      headers: {'Content-Type': 'application/json', 'x-goog-api-key': _apiKey},
      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {
                "text":
                    "Analyze the image and return a JSON object. First, verify if there is an animal.\n\nIf NO animal, return: {\"message\": \"error\", \"text\": \"no animal detected\"}\n\nIf YES, identify its mood and return the corresponding TMDB Genre IDs for both Movies and TV Shows based on this mapping:\n- Happy/Excited: Movie 35, TV 35\n- Energetic/Curious: Movie 12, TV 10759\n- Sad/Melancholic: Movie 18, TV 18\n- Scared/Alert: Movie 9648, TV 9648\n- Cute/Affectionate: Movie 10751, TV 10751\n- Neutral/Default: Movie 99, TV 99\n\nFormat: {\"message\": \"success\", \"text\": \"<1 short sentence description>\", \"movie_genre_id\": <int>, \"tv_genre_id\": <int>}",
              },
              {
                "inlineData": {"mimeType": "image/jpeg", "data": imageBase64},
              },
            ],
          },
        ],
        "generationConfig": {
          "temperature": 0.2,
          "maxOutputTokens": 600,
          "responseMimeType": "application/json",
        },
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final candidates = data['candidates'] as List?;
      if (candidates != null && candidates.isNotEmpty) {
        final parts = candidates[0]['content']['parts'] as List?;
        if (parts != null && parts.isNotEmpty) {
          final rawText = parts[0]['text']?.toString() ?? '';
          return _parseMoodResponse(rawText);
        }
      }
      const message = 'Sorry, I could not read the mood from the response.';
      _showError(message);
      return null;
    }

    throw Exception('API Error ${response.statusCode}: ${response.body}');
  }

  MoodResponse? _parseMoodResponse(String rawText) {
    try {
      final decoded = jsonDecode(rawText);
      if (decoded is! Map) {
        _showError('Invalid response format.');
        return null;
      }
      final message = decoded['message']?.toString().toLowerCase();
      final text = (decoded['text'] ?? decoded['moodText'])?.toString().trim();
      if (message == 'error') {
        _showError(text?.isNotEmpty == true ? text! : 'No animal detected.');
        return null;
      }
      if (message == 'success') {
        final response = MoodResponse.fromJson(
          decoded.map((key, value) => MapEntry(key.toString(), value)),
        );
        if (response.text.isNotEmpty &&
            response.movieGenreId > 0 &&
            response.tvGenreId > 0) {
          return response;
        }
      }
      _showError('Invalid response content.');
      return null;
    } catch (_) {
      _showError('Failed to parse response.');
      return null;
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    CustomSnackbar.show(context: context, message: message, isSuccess: false);
  }

  void _onFlipCamera() {
    if (!_hasCameraAccess || _isInitializing || _isCapturing) return;
    HapticFeedback.selectionClick();
    setState(() => _frontCamera = !_frontCamera);
    _initializeCamera(_frontCamera);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: AppTheme.backgroundColor,
        body: Stack(
          children: [
            Column(
              children: [
                const AppTopBar(
                  title: 'Take photo mood pet',
                  leading: SizedBox.shrink(),
                  action: SizedBox.shrink(),
                ),
                Expanded(child: _buildViewfinder()),
                _buildBottomBar(),
              ],
            ),
            if (_isCapturing) _buildWaitingOverlay(),
          ],
        ),
      ),
    );
  }

  Widget _buildViewfinder() {
    final horizontalPadding = getValueForScreenType(
      context: context,
      mobile: 28.0,
      tablet: 42.0,
    );
    final verticalPadding = getValueForScreenType(
      context: context,
      mobile: 24.0,
      tablet: 34.0,
    );
    final overlayInset = getValueForScreenType(
      context: context,
      mobile: 16.0,
      tablet: 22.0,
    );
    return Stack(
      fit: StackFit.expand,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalPadding,
          ),
          child: CameraPetFrame(
            frontCamera: _frontCamera,
            child: _buildCameraContent(),
          ),
        ),
        Positioned(
          top: overlayInset,
          right: overlayInset + 8,
          child: CameraFlipMiniButton(onTap: _onFlipCamera),
        ),
      ],
    );
  }

  Widget _buildCameraContent() {
    if (_cameraError != null) {
      return Container(
        color: Colors.black.withOpacity(0.2),
        alignment: Alignment.center,
        child: const Icon(Icons.error_outline, color: Colors.white70),
      );
    }

    final controller = _controller;
    if (controller == null || !controller.value.isInitialized) {
      final loadingSize = getValueForScreenType(
        context: context,
        mobile: 24.0,
        tablet: 30.0,
      );
      return Container(
        color: Colors.black.withOpacity(0.15),
        alignment: Alignment.center,
        child: SizedBox(
          width: loadingSize,
          height: loadingSize,
          child: const CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    return FittedBox(
      fit: BoxFit.cover,
      child: SizedBox(
        width: controller.value.previewSize?.height ?? 1,
        height: controller.value.previewSize?.width ?? 1,
        child: CameraPreview(controller),
      ),
    );
  }

  Widget _buildBottomBar() {
    final topPadding = getValueForScreenType(
      context: context,
      mobile: 10.0,
      tablet: 16.0,
    );
    final bottomPadding = getValueForScreenType(
      context: context,
      mobile: 32.0,
      tablet: 44.0,
    );
    final barHeight = getValueForScreenType(
      context: context,
      mobile: 84.0,
      tablet: 104.0,
    );
    return Container(
      // color: CameraTokens.bg,
      padding: EdgeInsets.fromLTRB(0, topPadding, 0, bottomPadding),
      child: SizedBox(
        height: barHeight,
        child: Stack(
          alignment: Alignment.center,
          children: [
            CameraPetShutterButton(onTap: _onCapture),
            Align(
              alignment: Alignment.centerLeft,
              child: CameraGalleryMiniButton(onTap: _onPickFromGallery),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWaitingOverlay() {
    final loaderSize = getValueForScreenType(
      context: context,
      mobile: 36.0,
      tablet: 48.0,
    );
    final textSize = getValueForScreenType(
      context: context,
      mobile: 14.0,
      tablet: 18.0,
    );
    return Positioned.fill(
      child: Container(
        color: Colors.black.withOpacity(0.55),
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: loaderSize,
              height: loaderSize,
              child: const CircularProgressIndicator(
                strokeWidth: 3,
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Analyzing mood...',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontSize: textSize,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
