import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  static const String _accentKey = 'accent_color';
  static const String _iconStyleKey = 'icon_style';
  static const String _gridColumnsKey = 'grid_columns';
  static const String _iconSizeKey = 'icon_size';
  static const String _showLabelsKey = 'show_labels';
  static const String _gestureNavKey = 'gesture_nav';

  // Defaults
  int _accentColorIndex = 0;
  String _iconStyle = 'rounded';
  int _gridColumns = 5;
  double _iconSize = 56.0;
  bool _showLabels = true;
  bool _gestureNavEnabled = true;

  int get accentColorIndex => _accentColorIndex;
  String get iconStyle => _iconStyle;
  int get gridColumns => _gridColumns;
  double get iconSize => _iconSize;
  bool get showLabels => _showLabels;
  bool get gestureNavEnabled => _gestureNavEnabled;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _accentColorIndex = prefs.getInt(_accentKey) ?? 0;
    _iconStyle = prefs.getString(_iconStyleKey) ?? 'rounded';
    _gridColumns = prefs.getInt(_gridColumnsKey) ?? 5;
    _iconSize = prefs.getDouble(_iconSizeKey) ?? 56.0;
    _showLabels = prefs.getBool(_showLabelsKey) ?? true;
    _gestureNavEnabled = prefs.getBool(_gestureNavKey) ?? true;
  }

  Future<void> setAccentColor(int index) async {
    _accentColorIndex = index;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_accentKey, index);
    notifyListeners();
  }

  Future<void> setIconStyle(String style) async {
    _iconStyle = style;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_iconStyleKey, style);
    notifyListeners();
  }

  Future<void> setGridColumns(int columns) async {
    _gridColumns = columns;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_gridColumnsKey, columns);
    notifyListeners();
  }

  Future<void> setIconSize(double size) async {
    _iconSize = size;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_iconSizeKey, size);
    notifyListeners();
  }

  Future<void> setShowLabels(bool value) async {
    _showLabels = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_showLabelsKey, value);
    notifyListeners();
  }

  Future<void> setGestureNav(bool value) async {
    _gestureNavEnabled = value;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_gestureNavKey, value);
    notifyListeners();
  }
}
