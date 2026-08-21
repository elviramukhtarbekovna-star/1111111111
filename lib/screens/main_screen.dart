import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../theme_colors.dart' show AppColors;
import '../widgets/header_and_search.dart';
import '../widgets/categories_block.dart';
import '../widgets/product_card.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ProductModel> targetProducts = [
      ProductModel('Наушники Beats by Dre', '400 000 ₩', 'Алматы', 'Сегодня, 15:30', 'assets/images/ggg.jpg'),
      ProductModel('Очки Prada', '80 000 ₩', 'Алматы', 'Сегодня, 15:30', 'assets/images/ooo.jpg'),
      ProductModel('Наушники Beats by Dre', '400 000 ₩', 'Алматы', 'Сегодня, 15:30', 'assets/images/ggg.jpg'),
      ProductModel('Очки Prada', '80 000 ₩', 'Алматы', 'Сегодня, 15:30', 'assets/images/ooo.jpg'),
    ];

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HeaderAndSearch(),
              const SizedBox(height: 20),


              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    width: double.infinity,
                    height: 115,
                    decoration: BoxDecoration(
                      color: AppColors.accentOrange,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Реклама',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          'здесь могла быть\nваша реклама',
                          style: TextStyle(
                            color: Colors.white10, // Полупрозрачный белый
                            fontSize: 14,
                            height: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Абстрактный круглый графический элемент справа на баннере
                  Positioned(
                    right: -10,
                    top: 15,
                    child: Opacity(
                      opacity: 0.3,
                      child: Container(
                        width: 90,
                        height: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // Точки пагинации под баннером (Dots Indicator)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(color: AppColors.accentOrange, shape: BoxShape.circle),
                  ),


                  const SizedBox(width: 4),
                  Container(
                    width: 6,
                    height: 6,
                    decoration: BoxDecoration(color: Colors.grey[700], shape: BoxShape.circle),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              const CategoriesBlock(),
              const SizedBox(height: 24),

              const Text(
                'Рекомендации',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),

              // Двухколоночная сетка рекомендаций
              Expanded(
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.82, // Пропорция карточки для исключения переполнения (overflow)
                  ),
                  itemCount: targetProducts.length,
                  itemBuilder: (context, index) {
                    return ProductCard(product: targetProducts[index]);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}