import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme_colors.dart';

class CategoryData {
  final String title;
  final IconData icon;
  CategoryData(this.title, this.icon);
}

class CategoriesBlock extends StatelessWidget {
  const CategoriesBlock({super.key});

  @override
  Widget build(BuildContext context) {
    final List<CategoryData> categories = [
      CategoryData('Одежда', Icons.checkroom_outlined),
      CategoryData('Недвижимость', Icons.apartment_outlined),
      CategoryData('Электроника', Icons.phone_android_outlined),
      CategoryData('Все для дома', Icons.build_outlined),
    ];

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Категории',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: const Text(
                'Посмотреть все',
                style: TextStyle(
                  color: AppColors.accentOrange,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: categories.map((cat) {
            return Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: const BoxDecoration(
                    color: AppColors.categoryIconBg,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Icon(cat.icon, color: Colors.black, size: 28),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  cat.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ],
    );
  }
}