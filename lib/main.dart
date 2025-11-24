import 'package:flutter/material.dart';
import 'package:pokedex/app_module.dart';
import 'package:pokedex/app_widget.dart';
import 'package:flutter_modular/flutter_modular.dart';

void main() {
  runApp(ModularApp(module: AppModule(), child:  AppWidget()));
}