import 'package:flutter/material.dart';

const Color _customcolor = Color(0xFF49146F);

const List<Color> _colorThemes = [
  _customcolor,
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.yellow,
  Colors.orange,
  Colors.pink,
];

class AppTheme {
  final int selectedColor;
  AppTheme({this.selectedColor= 6})
  :assert(
    selectedColor >= 0 && selectedColor <= _colorThemes.length -1,
    'Seleccionar colores entre 0 y ${_colorThemes.length-1}',
  );
  ThemeData theme(){
    return ThemeData(useMaterial3: true, brightness: Brightness.light, colorSchemeSeed: _colorThemes[selectedColor] );
  }
}