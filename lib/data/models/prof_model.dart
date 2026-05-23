
import 'package:flutter/material.dart';

class ProfModel{

  final String name;
  final String speciality;
  final String? hospital;
  final String? review;
  final String? rating;
  String? experience;
  int unReadMessage;
  final bool online;
  final bool available;
  Color color;

  ProfModel({
    required this.name,
    required this.speciality,
    required this.online,
    required this.available,
    required this.color,
    required this.unReadMessage,
    this.hospital,
    this.rating,
    this.review,
    this.experience,

});
}