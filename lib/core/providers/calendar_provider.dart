import 'package:flutter/material.dart';
import '../../models/task_model.dart';

enum CalendarMode {
  normal,
  promptSelected,
  promptInput,
  promptSubmitted,
  processing,
  optimized,
  optimizationResult,
  loading,
}

enum CalendarView {
  month,
  week,
}

class CalendarProvider extends ChangeNotifier {
  CalendarMode _mode = CalendarMode.normal;
  CalendarMode get mode => _mode;

  CalendarView _view = CalendarView.month;
  CalendarView get view => _view;

  DateTime _selectedDate = DateTime.now();
  DateTime get selectedDate => _selectedDate;

  String _promptText = "";
  String get promptText => _promptText;

  List<TaskModel> _allTasks = [
    TaskModel(
      id: '1',
      title: 'Morning Standup',
      subtitle: 'Team Sync',
      time: '09:00 AM',
      date: DateTime.now(),
      description: 'Daily team sync to discuss blockers and goals.',
      location: 'Google Meet',
      tags: ['sync', 'team'],
    ),
    TaskModel(
      id: '2',
      title: 'Client Call',
      subtitle: 'Project Review',
      time: '10:30 AM',
      date: DateTime.now(),
      description: 'Review the latest designs and plan backend architecture.',
      location: 'meet.google.com/abc-defg-hij',
      tags: ['client', 'important'],
    ),
    TaskModel(
      id: '3',
      title: 'Design Workshop',
      subtitle: 'UI/UX Planning',
      time: '01:00 PM',
      date: DateTime.now(),
      tags: ['design'],
    ),
    TaskModel(
      id: '4',
      title: 'Code Review',
      subtitle: 'Backend APIs',
      time: '03:30 PM',
      date: DateTime.now().add(const Duration(days: 1)), // Next day
      tags: ['dev'],
    ),
  ];

  List<TaskModel> get tasks => _allTasks.where((task) {
    return task.date.year == _selectedDate.year &&
           task.date.month == _selectedDate.month &&
           task.date.day == _selectedDate.day &&
           !task.isDeclined;
  }).toList();

  void setMode(CalendarMode newMode) {
    _mode = newMode;
    notifyListeners();
  }

  void setView(CalendarView newView) {
    _view = newView;
    notifyListeners();
  }

  void toggleView() {
    _view = _view == CalendarView.month ? CalendarView.week : CalendarView.month;
    notifyListeners();
  }

  void selectDate(DateTime date) {
    _selectedDate = date;
    setMode(CalendarMode.normal);
    notifyListeners();
  }

  void selectTask(String id) {
    _allTasks = _allTasks.map((task) {
      return task.copyWith(isSelected: task.id == id);
    }).toList();
    if (_allTasks.any((task) => task.isSelected)) {
      setMode(CalendarMode.promptSelected);
    } else {
      setMode(CalendarMode.normal);
    }
    notifyListeners();
  }

  void unselectAll() {
    _allTasks = _allTasks.map((task) => task.copyWith(isSelected: false)).toList();
    setMode(CalendarMode.normal);
  }

  void submitPrompt(String text) {
    _promptText = text;
    setMode(CalendarMode.promptSubmitted);
    
    // Simulate processing
    Future.delayed(const Duration(seconds: 1), () {
      setMode(CalendarMode.processing);
      Future.delayed(const Duration(seconds: 2), () {
        _applyOptimization();
      });
    });
  }

  void _applyOptimization() {
    _allTasks = _allTasks.map((task) {
      if (task.title == 'Client Call') {
        return task.copyWith(
          time: '11:00 AM',
          isRescheduled: true,
          isSelected: false,
        );
      }
      return task.copyWith(isSelected: false);
    }).toList();
    setMode(CalendarMode.optimized);
  }

  void confirmOptimization() {
    _allTasks = _allTasks.map((task) {
      return task.copyWith(isRescheduled: false);
    }).toList();
    _promptText = "";
    setMode(CalendarMode.normal);
  }

  void simulateLoading() {
    setMode(CalendarMode.loading);
    Future.delayed(const Duration(seconds: 2), () {
      setMode(CalendarMode.normal);
    });
  }

  void goToOptimizationResult() {
    setMode(CalendarMode.optimizationResult);
  }

  void removeTask(String id) {
    _allTasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }

  void declineTask(String id) {
    _allTasks = _allTasks.map((t) {
      if (t.id == id) {
        return t.copyWith(isDeclined: true);
      }
      return t;
    }).toList();
    notifyListeners();
  }

  void acceptTask(String id) {
    // Optionally perform logic when accepted
    notifyListeners();
  }

  void addTask(TaskModel task) {
    _allTasks.add(task);
    // Sort tasks by time if needed, but keeping it simple
    notifyListeners();
  }
}
