import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../controllers/cubits/product/product_cubit.dart';
import '../../../../controllers/cubits/product/product_state.dart';
import '../../../../core/constants/category_data.dart';
import 'category_item.dart';

class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCubit, ProductState>(
      builder: (context, state) {
        final selectedCategory = state is ProductLoaded
            ? state.selectedCategory
            : 'All';

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Categories',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  TextButton(
                    onPressed: () {
                      context.read<ProductCubit>().filterByCategory('All');
                    },
                    child: const Text('See All'),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              SizedBox(
                height: 120,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 16),
                  itemBuilder: (context, index) {
                    final category = categories[index];

                    return CategoryItem(
                      title: category.title,
                      icon: category.icon,
                      isSelected: selectedCategory == category.title,
                      onTap: () {
                        context.read<ProductCubit>().filterByCategory(
                          category.title,
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
