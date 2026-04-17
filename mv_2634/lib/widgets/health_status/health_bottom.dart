part of '../../views/health_status_detail_screen.dart';

class _BottomHealth extends StatefulWidget {
  final double screenWidth;
  final double screenHeight;

  const _BottomHealth({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  @override
  State<_BottomHealth> createState() => _BottomHealthState();
}

class _BottomHealthState extends State<_BottomHealth> {
  late final List<String> _todoList;
  late final List<bool> _checkedStates;
  late final TextEditingController _addTodoController;

  @override
  void initState() {
    super.initState();
    _todoList = <String>[
      'Give medicine 08:00',
      'Fresh water refill',
      'Walk for 20 minutes',
      'Evening meal portion',
      'Evening meal portion',
      'Evening meal portion',
      'Evening meal portion',
      'Evening meal portion',
      'Evening meal portion',
      'Evening meal portion',
    ];
    _checkedStates = List<bool>.generate(
      _todoList.length,
      (index) => index.isEven,
    );
    _addTodoController = TextEditingController();
  }

  @override
  void dispose() {
    _addTodoController.dispose();
    super.dispose();
  }

  void _toggleTodoCheck(int index) {
    if (index < 0 || index >= _checkedStates.length) {
      return;
    }
    setState(() {
      _checkedStates[index] = !_checkedStates[index];
    });
  }

  Future<void> _confirmAndDeleteTodo(int index) async {
    final shouldDelete =
        await showDialog<bool>(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              title: const Text('Delete todo'),
              content: const Text('Do you want to delete this todo item?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancel'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: const Text('Delete'),
                ),
              ],
            );
          },
        ) ??
        false;

    if (!shouldDelete || !mounted) {
      return;
    }

    if (index >= 0 && index < _todoList.length) {
      setState(() {
        _todoList.removeAt(index);
        _checkedStates.removeAt(index);
      });
    }
  }

  Future<void> _showAddTodoDialog(
    double screenWidth,
    double screenHeight,
  ) async {
    _addTodoController.clear();

    final newTodo = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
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
                          size: screenWidth * 0.065,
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
                        title: 'Add To-Dos',
                        topPaddingFactor: 0.01,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.04),
                TextField(
                  controller: _addTodoController,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: AppTheme.textWhiteColor,
                    fontWeight: FontWeight.w500,
                  ),
                  cursorColor: AppTheme.textWhiteColor,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: 'Vet Appointment',
                    hintStyle: Theme.of(context).textTheme.headlineSmall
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
                  ),
                ),
                SizedBox(height: screenHeight * 0.04),
                AppActionButton(
                  backgroundColor: AppTheme.primaryColor,
                  label: 'Save',
                  width: screenWidth * 0.35,
                  borderRadius: 50,
                  onTap: () {
                    final value = _addTodoController.text.trim();
                    if (value.isEmpty) {
                      return;
                    }
                    Navigator.of(dialogContext).pop(value);
                  },
                  textStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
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

    if (newTodo == null || newTodo.trim().isEmpty || !mounted) {
      return;
    }

    setState(() {
      _todoList.add(newTodo.trim());
      _checkedStates.add(false);
    });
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
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        ),
        Image.asset(
          AssetsPath.vector,
          width: screenWidth * 0.1,
          height: screenWidth * 0.1,
          fit: BoxFit.contain,
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
      child: _buildTodoList(widget.screenWidth, widget.screenHeight, context),
    );
  }

  Widget _buildTodoList(
    double screenWidth,
    double screenHeight,
    BuildContext context,
  ) {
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
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  physics: const BouncingScrollPhysics(),
                  itemCount: _todoList.length,
                  itemBuilder: (context, index) {
                    final todo = _todoList[index];
                    final isChecked = _checkedStates[index];

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.03,
                        vertical: screenHeight * 0.007,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () => _toggleTodoCheck(index),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Padding(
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
                                  SizedBox(width: screenWidth * 0.014),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          todo,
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
                              color: AppTheme.textBlackColor.withOpacity(0.65),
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
                width: screenWidth * 0.4,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10.0,
                  vertical: 4.0,
                ),
                labelSpacing: screenWidth * 0.02,
                borderRadius: 50,
                onTap: () {
                  _showAddTodoDialog(screenWidth, screenHeight);
                },
                textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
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
