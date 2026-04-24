import 'package:flutter/material.dart';
import 'package:responsive_builder/responsive_builder.dart';
import '../../../../core/theme/theme.dart';
import '../../../../core/constant/assets_path.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../widgets/common/app_action_button.dart';
import '../../bloc/health_detail/healthDetailEvent.dart';
import '../../bloc/health_detail/healthDetailBloc.dart';
import '../../bloc/health_detail/healthDetailState.dart';
// ignore_for_file: deprecated_member_use

class BottomHealth extends StatefulWidget {
  final double screenWidth;
  final double screenHeight;

  const BottomHealth({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  @override
  State<BottomHealth> createState() => _BottomHealthState();
}

class _BottomHealthState extends State<BottomHealth> {
  late final TextEditingController _addTodoController;

  String? _validateTodoInput(String rawValue, List<String> existingTitles) {
    final value = rawValue.trim();

    if (value.isEmpty) {
      return 'Please enter todo title';
    }

    if (value.length < 3) {
      return 'Todo title must be at least 3 characters';
    }

    if (value.length > 80) {
      return 'Todo title must be at most 80 characters';
    }

    final normalizedValue = value.toLowerCase();
    final hasDuplicate = existingTitles.any(
      (title) => title.trim().toLowerCase() == normalizedValue,
    );

    if (hasDuplicate) {
      return 'This todo already exists';
    }

    return null;
  }

  @override
  void initState() {
    super.initState();
    _addTodoController = TextEditingController();
  }

  @override
  void dispose() {
    _addTodoController.dispose();
    super.dispose();
  }

  void _toggleTodoCheck(int index) {
    context.read<HealthDetailBloc>().add(ToggleTodoTaskEvent(index: index));
  }

  Future<void> _confirmAndDeleteTodo(int index) async {
    final shouldDelete =
        await showDialog<bool>(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              title: Text(
                'Delete todo',
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
              ),
              content: Text(
                'Do you want to delete this todo item?',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: Text(
                    'Cancel',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.textBlackColor.withOpacity(0.6),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: Text(
                    'Delete',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.red.shade400,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            );
          },
        ) ??
        false;

    if (!shouldDelete || !mounted) {
      return;
    }

    context.read<HealthDetailBloc>().add(DeleteTodoTaskEvent(index: index));
  }

  Future<void> _showAddTodoDialog(
    double screenWidth,
    double screenHeight, {
    int? todoIndex,
    String? initialTitle,
  }) async {
    if (initialTitle != null) {
      _addTodoController.text = initialTitle;
    } else {
      _addTodoController.clear();
    }
    final healthDetailBloc = context.read<HealthDetailBloc>();
    String? validationMessage;
    final existingTitles = healthDetailBloc.state.todoList
        .asMap()
        .entries
        .where((entry) => entry.key != todoIndex)
        .map((entry) => entry.value.title)
        .toList();

    final newTodo = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {
            return Dialog(
              backgroundColor: Colors.transparent,
              insetPadding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.05,
              ),
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: screenWidth * 0.04,
                  vertical: screenHeight * 0.02,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF6E5A48),
                  borderRadius: BorderRadius.circular(50),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 4.0),
                          child: GestureDetector(
                            onTap: () => Navigator.of(dialogContext).pop(),
                            child: Icon(
                              Icons.cancel,
                              size: getValueForScreenType(
                                context: context,
                                mobile: screenWidth * 0.065,
                                tablet: screenWidth * 0.045,
                              ),
                              color: Colors.black,
                            ),
                          ),
                        ),
                        SizedBox(width: screenWidth * 0.03),
                        Expanded(
                          child: _buildTodoHeader(
                            context: context,
                            screenWidth: screenWidth * 0.8,
                            screenHeight: screenHeight,
                            title: todoIndex != null
                                ? 'Update To-Dos'
                                : 'Add To-Dos',
                            topPaddingFactor: 0.01,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.04),
                    TextField(
                      controller: _addTodoController,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(
                            color: AppTheme.textWhiteColor,
                            fontWeight: FontWeight.w500,
                          ),
                      cursorColor: AppTheme.textWhiteColor,
                      textAlign: TextAlign.center,
                      maxLength: 80,
                      onChanged: (_) {
                        if (validationMessage != null) {
                          setDialogState(() {
                            validationMessage = null;
                          });
                        }
                      },
                      onSubmitted: (_) {
                        final error = _validateTodoInput(
                          _addTodoController.text,
                          existingTitles,
                        );
                        if (error != null) {
                          setDialogState(() {
                            validationMessage = error;
                          });
                          return;
                        }
                        if (todoIndex != null) {
                          healthDetailBloc.add(
                            UpdateTodoTaskEvent(
                              index: todoIndex,
                              newTitle: _addTodoController.text.trim(),
                            ),
                          );
                        } else {
                          healthDetailBloc.add(
                            AddTodoTaskEvent(
                              title: _addTodoController.text.trim(),
                            ),
                          );
                        }
                        Navigator.of(
                          dialogContext,
                        ).pop(_addTodoController.text.trim());
                      },
                      decoration: InputDecoration(
                        isDense: true,
                        counterText: '',
                        hintText: 'Vet Appointment',
                        errorText: validationMessage,
                        errorStyle: Theme.of(context).textTheme.bodySmall
                            ?.copyWith(color: Colors.red.shade200),
                        hintStyle: Theme.of(context).textTheme.bodyMedium
                            ?.copyWith(
                              color: AppTheme.textWhiteColor.withOpacity(0.75),
                              fontWeight: FontWeight.w400,
                            ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: AppTheme.textWhiteColor,
                            width: 3,
                          ),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: AppTheme.textWhiteColor,
                            width: 3,
                          ),
                        ),
                        errorBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red.shade200,
                            width: 2,
                          ),
                        ),
                        focusedErrorBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.red.shade200,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.04),
                    AppActionButton(
                      backgroundColor: AppTheme.primaryColor,
                      label: 'Save',
                      width: screenWidth * 0.35,
                      borderRadius: 50,
                      onTap: () {
                        final error = _validateTodoInput(
                          _addTodoController.text,
                          existingTitles,
                        );
                        if (error != null) {
                          setDialogState(() {
                            validationMessage = error;
                          });
                          return;
                        }
                        if (todoIndex != null) {
                          healthDetailBloc.add(
                            UpdateTodoTaskEvent(
                              index: todoIndex,
                              newTitle: _addTodoController.text.trim(),
                            ),
                          );
                        } else {
                          healthDetailBloc.add(
                            AddTodoTaskEvent(
                              title: _addTodoController.text.trim(),
                            ),
                          );
                        }
                        Navigator.of(
                          dialogContext,
                        ).pop(_addTodoController.text.trim());
                      },
                      textStyle: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(
                            color: AppTheme.textWhiteColor,
                            fontWeight: FontWeight.w800,
                          ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                        vertical: 4.0,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (newTodo == null || newTodo.trim().isEmpty || !mounted) {
      return;
    }
  }

  Widget _buildTodoHeader({
    required BuildContext context,
    required double screenWidth,
    required double screenHeight,
    required String title,
    double topPaddingFactor = 0.02,
  }) {
    return Stack(
      alignment: Alignment.topRight,
      children: [
        Padding(
          padding: EdgeInsets.only(top: screenHeight * topPaddingFactor),
          child: Container(
            alignment: Alignment.center,
            width: double.infinity,
            height: screenHeight * 0.04,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textWhiteColor,
                fontSize: getValueForScreenType(
                  context: context,
                  mobile: 16,
                  tablet: 30,
                ),
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        Image.asset(
          AssetsPath.vector,
          width: getValueForScreenType(
            context: context,
            mobile: screenWidth * 0.1,
            tablet: screenWidth * 0.08,
          ),
          height: getValueForScreenType(
            context: context,
            mobile: screenWidth * 0.1,
          ),
          fit: BoxFit.contain,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HealthDetailBloc, HealthDetailState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
          child: _buildTodoList(
            widget.screenWidth,
            widget.screenHeight,
            context,
            state,
          ),
        );
      },
    );
  }

  Widget _buildTodoList(
    double screenWidth,
    double screenHeight,
    BuildContext context,
    HealthDetailState state,
  ) {
    final todoList = state.todoList;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildTodoHeader(
          context: context,
          screenWidth: screenWidth,
          screenHeight: screenHeight,
          title: 'To-dos',
        ),
        SizedBox(height: screenHeight * 0.01),
        Container(
          width: double.infinity,
          height: screenHeight * 0.29,
          decoration: BoxDecoration(
            color: AppTheme.backgroundColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Color.fromRGBO(117, 117, 117, 0.69),
                offset: Offset(4, 4),
                blurRadius: 0,
              ),
            ],
          ),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Expanded(
                child: state.isLoading && todoList.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : todoList.isEmpty
                    ? Center(
                        child: Text(
                          'No task',
                          style: Theme.of(context).textTheme.bodyMedium
                              ?.copyWith(
                                color: AppTheme.textBlackColor.withOpacity(0.6),
                                fontWeight: FontWeight.w500,
                              ),
                        ),
                      )
                    : ListView.builder(
                        padding: EdgeInsets.zero,
                        physics: const BouncingScrollPhysics(),
                        itemCount: todoList.length,
                        itemBuilder: (context, index) {
                          final todo = todoList[index];
                          final isChecked = todo.isCompleted;

                          return Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.03,
                              vertical: screenHeight * 0.007,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  behavior: HitTestBehavior.translucent,
                                  onTap: () => _toggleTodoCheck(index),
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      bottom: screenHeight * 0.0015,
                                    ),
                                    child: Image.asset(
                                      isChecked
                                          ? AssetsPath.checked
                                          : AssetsPath.unChecked,
                                      width:
                                          screenWidth *
                                          (isChecked ? 0.068 : 0.052),
                                      height:
                                          screenWidth *
                                          (isChecked ? 0.068 : 0.052),
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                                SizedBox(width: screenWidth * 0.014),
                                Expanded(
                                  child: GestureDetector(
                                    behavior: HitTestBehavior.translucent,
                                    onTap: () => _showAddTodoDialog(
                                      screenWidth,
                                      screenHeight,
                                      todoIndex: index,
                                      initialTitle: todo.title,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          todo.title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                fontWeight: FontWeight.w500,
                                                color: AppTheme.textBlackColor,
                                              ),
                                        ),
                                        SizedBox(height: screenHeight * 0.006),
                                        Container(
                                          width: double.infinity,
                                          height: 1,
                                          color: AppTheme.textBlackColor
                                              .withOpacity(0.35),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: screenWidth * 0.01),
                                GestureDetector(
                                  onTap: () => _confirmAndDeleteTodo(index),
                                  child: Icon(
                                    Icons.close,
                                    size: screenWidth * 0.05,
                                    color: AppTheme.textBlackColor.withOpacity(
                                      0.65,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
              const SizedBox(height: 12),
              AppActionButton(
                label: 'Add',
                icon: Icons.add_circle_outline_rounded,
                iconPosition: AppActionButtonIconPosition.trailing,
                width: screenWidth * 0.3,
                padding: const EdgeInsets.symmetric(
                  // horizontal: 10.0,
                  vertical: 8.0,
                ),
                borderRadius: 50,
                iconSize: getValueForScreenType(
                  context: context,
                  mobile: 24,
                  tablet: 36,
                ),
                onTap: () {
                  _showAddTodoDialog(screenWidth, screenHeight);
                },
                textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppTheme.textWhiteColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ],
    );
  }
}
