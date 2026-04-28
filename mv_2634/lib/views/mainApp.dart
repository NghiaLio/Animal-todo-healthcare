// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../core/theme/theme.dart';
import '../features/media/views/media_preview_screen.dart';
import '../core/utils/notificationService.dart';
import '../features/home/views/homeScreen.dart';
import '../features/todo/views/todoScreen.dart';
import '../features/chatbot/views/chatBotScreen.dart';
import '../features/mood_pet/views/cameraScreen.dart';

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> with TickerProviderStateMixin {
  int _currentIndex = 0;
  late PageController _pageController;
  late List<AnimationController> _animationControllers;

  static const List<IconData> _icons = [
    Icons.home_rounded,
    Icons.checklist_rounded,
    Icons.movie_sharp,
    Icons.smart_toy,
    Icons.mood,
  ];

  static const List<String> _labels = [
    'Home',
    'Todo',
    'Media',
    'ChatBot',
    'Mood Pet',
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);

    // Tạo animation controller cho mỗi icon
    _animationControllers = List.generate(
      _icons.length,
      (index) => AnimationController(
        duration: const Duration(milliseconds: 400),
        vsync: this,
      ),
    );

    // Khởi động animation cho item đầu tiên
    _animationControllers[0].forward();

    NotificationService.instance.requestPermission();
  }

  @override
  void dispose() {
    _pageController.dispose();
    for (var controller in _animationControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _onNavItemTapped(int index) {
    if (index != _currentIndex) {
      // Unfocus keyboard when switching screens
      FocusScope.of(context).unfocus();

      // Dừng animation item cũ
      _animationControllers[_currentIndex].reverse();

      // Bắt đầu animation item mới
      _animationControllers[index].forward();

      setState(() => _currentIndex = index);

      // Chuyển trang với animation
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: const NeverScrollableScrollPhysics(),
        children: [
          const HomeScreen(),
          const TodoScreen(),
          const MediaPreviewScreen(),
          const ChatBotScreen(),
          CameraScreen(
            currentIndex: _currentIndex,
            tabIndex: 4,
            onPermissionDenied: () => _onNavItemTapped(0),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onNavItemTapped,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppTheme.backgroundButtonColor,
        elevation: 0,
        items: List.generate(
          _icons.length,
          (index) => BottomNavigationBarItem(
            icon: _buildAnimatedIcon(index),
            label: _labels[index],
          ),
        ),
        selectedItemColor: AppTheme.textWhiteColor,
        unselectedItemColor: AppTheme.textWhiteColor.withOpacity(0.29),
        selectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: getValueForScreenType(
            context: context,
            mobile: 14,
            tablet: 18,
          ),
        ),
        unselectedLabelStyle: TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: getValueForScreenType(
            context: context,
            mobile: 12,
            tablet: 16,
          ),
        ),
        iconSize: getValueForScreenType(
          context: context,
          mobile: 24,
          tablet: 40,
        ),
      ),
    );
  }

  Widget _buildAnimatedIcon(int index) {
    return ScaleTransition(
      scale: Tween<double>(begin: 1.0, end: 1.2).animate(
        CurvedAnimation(
          parent: _animationControllers[index],
          curve: Curves.elasticOut,
        ),
      ),
      child: Icon(_icons[index], size: 28),
    );
  }
}
