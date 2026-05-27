import 'package:flutter/foundation.dart';

class UserProvider extends ChangeNotifier {
  String _name = 'Alex';
  int _streak = 4;
  String? _selectedEnergy;
  String? _selectedTime;
  final Set<String> _selectedTaskIds = {};

  String get name => _name;
  int get streak => _streak;
  String? get selectedEnergy => _selectedEnergy;
  String? get selectedTime => _selectedTime;
  Set<String> get selectedTaskIds => _selectedTaskIds;

  void setName(String name) {
    _name = name;
    notifyListeners();
  }

  void setEnergy(String energy) {
    _selectedEnergy = energy;
    notifyListeners();
  }

  void setTime(String time) {
    _selectedTime = time;
    notifyListeners();
  }

  void toggleTaskSelection(String id) {
    if (_selectedTaskIds.contains(id)) {
      _selectedTaskIds.remove(id);
    } else {
      _selectedTaskIds.add(id);
    }
    notifyListeners();
  }

  void incrementStreak() {
    _streak++;
    notifyListeners();
  }

  void resetStuckFlow() {
    _selectedEnergy = null;
    _selectedTime = null;
    _selectedTaskIds.clear();
    notifyListeners();
  }
}
