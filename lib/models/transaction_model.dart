import 'package:flutter/material.dart';

class TransactionModel {
  final String title;
  final String date;
  final String category;
  final double amount;
  final IconData icon;

  TransactionModel({
    required this.title,
    required this.date,
    required this.category,
    required this.amount,
    required this.icon,
  });
}
