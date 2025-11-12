import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _SearchQuery = '';
  String get SearchQuery => _SearchQuery;
  set SearchQuery(String value) {
    _SearchQuery = value;
  }

  List<String> _filteredComponents = [
    'Carpentry',
    'Sewing',
    'Business Management',
    'Financial Management'
  ];
  List<String> get filteredComponents => _filteredComponents;
  set filteredComponents(List<String> value) {
    _filteredComponents = value;
  }

  void addToFilteredComponents(String value) {
    filteredComponents.add(value);
  }

  void removeFromFilteredComponents(String value) {
    filteredComponents.remove(value);
  }

  void removeAtIndexFromFilteredComponents(int index) {
    filteredComponents.removeAt(index);
  }

  void updateFilteredComponentsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    filteredComponents[index] = updateFn(_filteredComponents[index]);
  }

  void insertAtIndexInFilteredComponents(int index, String value) {
    filteredComponents.insert(index, value);
  }

  String _image = '';
  String get image => _image;
  set image(String value) {
    _image = value;
  }
}
