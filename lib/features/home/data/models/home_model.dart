import 'package:flutter/material.dart';


class HomeModel {
  final String title;
  final Image image;
  final VoidCallback onTap;
  HomeModel({
    required this.title,
    required this.image,
    required this.onTap,
  });
  
}

