import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_styles.dart';
import '../models/coffee_item.dart';
import '../widgets/category_chip.dart';
import '../widgets/coffee_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedCategoryIndex = 0;
  final List<String> _categories = ['Hot Coffee', 'Cold Coffee', 'Espresso'];

  final List<CoffeeItem> _coffeeItems = [
    CoffeeItem(
      id: '1',
      name: 'Caramel Macchiato',
      description: 'Rich espresso with sweet buttery caramel',
      price: 4.50,
      imageUrl: AppAssets.macchiato,
    ),
    CoffeeItem(
      id: '2',
      name: 'Vanilla Latte',
      description: 'Velvety steamed milk and madagascar vanilla',
      price: 4.25,
      imageUrl: AppAssets.latte,
    ),
    CoffeeItem(
      id: '3',
      name: 'Dark Roast Espresso',
      description: 'Pure, intense chocolate and nutty notes',
      price: 3.50,
      imageUrl: AppAssets.espresso,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Image.asset(AppAssets.logo, height: 40),
                      Text(
                        'Bean & Brew',
                        style: AppStyles.headingMedium.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 24,
                        ),
                      ),
                    ],
                  ),
                  // Image.asset(AppAssets.logo, height: 40),
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.textDark, width: 2),
                    ),
                    child: const CircleAvatar(
                      radius: 15,
                      backgroundColor: Colors.transparent,
                      child: Icon(
                        Icons.person_outline,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),

              // Greeting
              Text(
                'Welcome back,',
                style: AppStyles.bodyMedium.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Good Morning, Coffee\nLover!',
                style: AppStyles.headingLarge.copyWith(height: 1.2),
              ),
              const SizedBox(height: 32),

              // Search Bar
              TextField(
                style: AppStyles.bodyMedium,
                decoration: InputDecoration(
                  hintText: 'Search your favorite brew...',
                  hintStyle: AppStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  prefixIcon: const Icon(
                    Icons.search,
                    color: AppColors.textSecondary,
                  ),
                  filled: true,
                  fillColor: AppColors.inputFill,
                  contentPadding: const EdgeInsets.symmetric(vertical: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(
                      color: AppColors.inputBorder,
                      width: 1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Categories
              SizedBox(
                height: 48,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    return CategoryChip(
                      label: _categories[index],
                      isSelected: _selectedCategoryIndex == index,
                      onTap: () {
                        setState(() {
                          _selectedCategoryIndex = index;
                        });
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 32),

              // Coffee List
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _coffeeItems.length,
                itemBuilder: (context, index) {
                  return CoffeeCard(item: _coffeeItems[index]);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
