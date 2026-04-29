// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_builder/responsive_builder.dart';

import '../../../widgets/common/app_action_button.dart';

import '../../../core/theme/theme.dart';
import '../bloc/todo_schedule_bloc.dart';
import '../bloc/todo_schedule_event.dart';
import '../bloc/todo_schedule_state.dart';
import '../models/taskTodoSchedule.dart';
import '../../../widgets/common/weakDayPicker.dart';
import 'TaskDetailScreen.dart';

enum TypeScreenTodo { details, edit, add }

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  bool _isDeleteMode = false;
  final Set<int> _selectedIds = {};

  @override
  void initState() {
    super.initState();
    context.read<TodoScheduleBloc>().add(
      LoadTodoScheduleEvent(_formatDate(DateTime.now())),
    );
  }

  DateTime _selectedDate = DateTime.now();

  String _formatDate(DateTime date) {
    return date.toIso8601String().split('T')[0];
  }

  void _navigateToAdd() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => TaskDetailScreen(
          task: null,
          typeScreenTodo: TypeScreenTodo.add,
          selectedDate: _selectedDate,
        ),
      ),
    );
    if (mounted) {
      context.read<TodoScheduleBloc>().add(
        LoadTodoScheduleEvent(_formatDate(_selectedDate)),
      );
    }
  }

  void _handleBulkDelete() {
    if (_selectedIds.isNotEmpty) {
      context.read<TodoScheduleBloc>().add(
        BulkDeleteTodoScheduleEvent(
          _selectedIds.toList(),
          _formatDate(_selectedDate),
        ),
      );
      setState(() {
        _selectedIds.clear();
        _isDeleteMode = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppTheme.secondBackgroundColor,
      // appBar: AppBar(backgroundColor: AppTheme.primaryColor, elevation: 0),
      body: BlocBuilder<TodoScheduleBloc, TodoScheduleState>(
        builder: (context, state) {
          final hasTasks = state.schedules.isNotEmpty;
          return Column(
            children: [
              _buildCustomHeader(context),
              Expanded(
                child: Stack(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // appbar
                          _buildHeader(screenWidth, hasTasks),
                          const SizedBox(height: 20),
                          _buildDayPicker(),
                          const SizedBox(height: 24),
                          _buildTodoList(),
                        ],
                      ),
                    ),
                    _buildDeleteButton(screenWidth),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildCustomHeader(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      width: double.infinity,
      color: AppTheme.primaryColor,
      padding: EdgeInsets.only(
        left: screenWidth * 0.03,
        right: screenWidth * 0.03,
        top: screenHeight * 0.05,
        bottom: 4,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Text(
            'Todo Schedule',
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppTheme.textWhiteColor,
              fontWeight: FontWeight.w800,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: PopupMenuButton<String>(
              icon:  Icon(Icons.help_outline, color: Colors.white, size: getValueForScreenType(
                context: context,
                mobile: 24,
                tablet: 36,
              ),),
              color: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              itemBuilder: (context) => [
                _buildLegendItem('Overdue', const Color(0xFFC74545)),
                _buildLegendItem('Ongoing', const Color(0xFF45C75E)),
                _buildLegendItem('Upcoming', const Color(0xFF9C45C7)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(double screenWidth, bool hasTasks) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        !_isDeleteMode
            ? AppActionButton(
                label: 'Add',
                width: getValueForScreenType(
                  context: context,
                  mobile: screenWidth * 0.35,
                  tablet: screenWidth * 0.25,
                ),
                icon: Icons.add_circle_outline,
                iconSize: getValueForScreenType(
                  context: context,
                  mobile: 30,
                  tablet: 50,
                ),
                textSize: getValueForScreenType(
                  context: context,
                  mobile: 20,
                  tablet: 32,
                ),
                iconPosition: AppActionButtonIconPosition.leading,
                padding: const EdgeInsets.symmetric(vertical: 8.0),
                onTap: _navigateToAdd,
              )
            : const SizedBox(),
        if (hasTasks || _isDeleteMode)
          GestureDetector(
            onTap: () {
              setState(() {
                _isDeleteMode = !_isDeleteMode;
                if (!_isDeleteMode) _selectedIds.clear();
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: getValueForScreenType(
                context: context,
                mobile: screenWidth * 0.1,
                tablet: screenWidth * 0.08,
              ),
              width: getValueForScreenType(
                context: context,
                mobile: screenWidth * 0.1,
                tablet: screenWidth * 0.08,
              ),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _isDeleteMode
                    ? Colors.red.withOpacity(0.8)
                    : AppTheme.backgroundButtonColor.withOpacity(0.5),
              ),
              child: Icon(
                _isDeleteMode ? Icons.close : Icons.delete,
                size: getValueForScreenType(
                  context: context,
                  mobile: 24,
                  tablet: 36,
                ),
                color: AppTheme.textWhiteColor,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildDayPicker() {
    return WeekDayPicker(
      isAcronym: true,
      onDaySelected: (day) {
        setState(() {
          _selectedDate = day;
          _selectedIds.clear();
        });
        context.read<TodoScheduleBloc>().add(
          LoadTodoScheduleEvent(_formatDate(day)),
        );
      },
    );
  }

  Widget _buildTodoList() {
    return Expanded(
      child: TodoList(
        selectedDate: _selectedDate,
        isDeleteMode: _isDeleteMode,
        selectedIds: _selectedIds,
        onToggleSelect: (id) {
          setState(() {
            if (_selectedIds.contains(id)) {
              _selectedIds.remove(id);
            } else {
              _selectedIds.add(id);
            }
          });
        },
      ),
    );
  }

  Widget _buildDeleteButton(double screenWidth) {
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 400),
      curve: Curves.fastOutSlowIn,
      bottom: (_isDeleteMode && _selectedIds.isNotEmpty) ? 30 : -100,
      left: 16,
      right: 16,
      child: AppActionButton(
        label: 'Delete Selected (${_selectedIds.length})',
        onTap: _handleBulkDelete,
        backgroundColor: Colors.redAccent,
        padding: const EdgeInsets.symmetric(vertical: 10.0),
      ),
    );
  }

  PopupMenuItem<String> _buildLegendItem(String text, Color color) {
    final double size = getValueForScreenType(
      context: context,
      mobile: 16,
      tablet: 24,
    );
    return PopupMenuItem<String>(
      enabled: false,
      child: Row(
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Text(
            text,
            style: const TextStyle(
              color: AppTheme.textBlackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class TodoList extends StatelessWidget {
  final DateTime selectedDate;
  final bool isDeleteMode;
  final Set<int> selectedIds;
  final Function(int) onToggleSelect;

  const TodoList({
    super.key,
    required this.selectedDate,
    required this.isDeleteMode,
    required this.selectedIds,
    required this.onToggleSelect,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TodoScheduleBloc, TodoScheduleState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.errorMessage != null) {
          return Center(child: Text(state.errorMessage!));
        }
        if (state.schedules.isEmpty) {
          return const Center(child: Text('No tasks found'));
        }
        final List<TodoScheduleItem> items = state.schedules;
        return ListView.separated(
          padding: const EdgeInsets.only(bottom: 24),
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(height: 18),
          itemBuilder: (context, index) {
            final item = items[index];
            return _buildTaskItem(context, item);
          },
        );
      },
    );
  }

  Widget _buildTaskItem(BuildContext context, TodoScheduleItem item) {
    final textTheme = Theme.of(context).textTheme;
    final isSelected = selectedIds.contains(item.id);

    return GestureDetector(
      onTap: () async {
        if (isDeleteMode) {
          if (item.id != null) onToggleSelect(item.id!);
          return;
        }

        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TaskDetailScreen(
              task: item,
              typeScreenTodo: TypeScreenTodo.details,
              selectedDate: selectedDate,
            ),
          ),
        );
        if (context.mounted) {
          context.read<TodoScheduleBloc>().add(
            LoadTodoScheduleEvent(selectedDate.toIso8601String().split('T')[0]),
          );
        }
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Animated Checkbox
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: isDeleteMode ? 40 : 0,
            child: isDeleteMode
                ? Transform.scale(
                    scale: getValueForScreenType(
                      context: context,
                      mobile: 1.4,
                      tablet: 1.8,
                    ),
                    child: Checkbox(
                      shape: const CircleBorder(),
                      value: isSelected,
                      activeColor: AppTheme.primaryColor,
                      onChanged: (_) => onToggleSelect(item.id!),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.2 - 10,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  item.startTime,
                  textAlign: TextAlign.right,
                  style: textTheme.titleMedium?.copyWith(
                    color: AppTheme.textBlackColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  item.endTime,
                  textAlign: TextAlign.right,
                  style: textTheme.titleMedium?.copyWith(
                    color: AppTheme.textBlackColor.withOpacity(0.55),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            width: 1,
            height: 118,
            color: AppTheme.textBlackColor.withOpacity(0.18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                constraints: const BoxConstraints(minHeight: 118),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 16,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? item.cardColor.withOpacity(0.5)
                      : item.cardColor,
                  borderRadius: BorderRadius.circular(18),
                  border: isSelected
                      ? Border.all(color: Colors.white, width: 2)
                      : null,
                  boxShadow: const [
                    BoxShadow(
                      color: AppTheme.boxshadowColor,
                      blurRadius: 0,
                      offset: Offset(6, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      item.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.titleMedium?.copyWith(
                        color: AppTheme.textWhiteColor,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _buildInfoRow(
                      icon: Icons.location_on_outlined,
                      text: item.location,
                      context: context,
                    ),
                    const SizedBox(height: 4),
                    _buildInfoRow(
                      icon: Icons.person_outline,
                      text: item.owner,
                      context: context,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String text,
    required BuildContext context,
  }) {
    return Row(
      children: [
        Icon(
          icon,
          size: getValueForScreenType(context: context, mobile: 18, tablet: 24),
          color: AppTheme.textWhiteColor,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: AppTheme.textWhiteColor,
              fontSize: getValueForScreenType(
                context: context,
                mobile: 16,
                tablet: 20,
              ),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
