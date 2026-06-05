import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/category_model.dart';
import '../models/transaction_model.dart';

class SpendController extends GetxController {
  RxInt selectedCategory = 0.obs;

  final categories = <CategoryModel>[
    CategoryModel(
      name: "Food",
      amount: 5200,
      icon: Icons.fastfood_rounded,
    ),
    CategoryModel(
      name: "Travel",
      amount: 8000,
      icon: Icons.flight_takeoff_rounded,
    ),
    CategoryModel(
      name: "Shopping",
      amount: 4500,
      icon: Icons.shopping_bag_rounded,
    ),
    CategoryModel(
      name: "Health",
      amount: 1200,
      icon: Icons.favorite_rounded,
    ),
    CategoryModel(
      name: "Movies",
      amount: 2100,
      icon: Icons.movie_rounded,
    ),
  ];

  final transactions = <TransactionModel>[
    TransactionModel(
      title: "Swiggy",
      date: "Today",
      category: "Food",
      amount: 450,
      icon: Icons.fastfood,
    ),
    TransactionModel(
      title: "Uber",
      date: "Yesterday",
      category: "Travel",
      amount: 230,
      icon: Icons.local_taxi,
    ),
    TransactionModel(
      title: "Amazon",
      date: "2 days ago",
      category: "Shopping",
      amount: 1299,
      icon: Icons.shopping_bag,
    ),
    TransactionModel(
      title: "Netflix",
      date: "3 days ago",
      category: "Movies",
      amount: 499,
      icon: Icons.movie,
    ),
    TransactionModel(
      title: "Apollo",
      date: "4 days ago",
      category: "Health",
      amount: 700,
      icon: Icons.favorite,
    ),
    TransactionModel(
      title: "Dominos",
      date: "5 days ago",
      category: "Food",
      amount: 850,
      icon: Icons.fastfood,
    ),
    TransactionModel(
      title: "MakeMyTrip",
      date: "6 days ago",
      category: "Travel",
      amount: 3200,
      icon: Icons.flight,
    ),
  ];
}
