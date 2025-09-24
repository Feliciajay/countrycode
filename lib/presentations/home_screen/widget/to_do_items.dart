import 'package:flutter/material.dart';

class TodoItem {
  TodoItem({required this.text}) : id = UniqueKey().toString();

  final String id;
  String text;
  bool done = false;
  String? note;
}
