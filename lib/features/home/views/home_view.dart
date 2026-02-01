import 'package:flutter/material.dart';
import 'package:my_app/core/constants/app_colors.dart';
import 'package:my_app/features/home/widgets/card_item.dart';
import 'package:my_app/features/product/views/product_details_view.dart';
import 'package:my_app/shared/custom_text.dart';
import '../widgets/search_field.dart';
import 'package:gap/gap.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final List<String> categories = [
    'All',
    'Combo',
    'Sliders',
    'Classic',
  ];

  int selectedCategory = 0;

  // Simple header widget to replace undefined UserHeader
  Widget userHeader() {
    return Row(
      children: [
        CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.primary,
            child: const Icon(Icons.person, color: Colors.white)),
        const Gap(12),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
                text: 'Hi, Sara',
                weight: FontWeight.w700,
                color: Colors.black87),
            Gap(2),
            CustomText(
                text: 'Good morning',
                weight: FontWeight.w400,
                color: Colors.black54),
          ],
        ),
        const Spacer(),
        IconButton(
            onPressed: () {}, icon: const Icon(Icons.notifications_outlined)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            // Appbar + search + chips in a single SliverToBoxAdapter
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(75),
                    userHeader(),
                    const Gap(25),
                    const SearchField(),
                    const Gap(20),
                    FoodCategory(
                        selectedIndex: selectedCategory,
                        categories: categories,
                        onChanged: (index) =>
                            setState(() => selectedCategory = index)),
                    const Gap(20),
                  ],
                ),
              ),
            ),
            // Grid view as a sliver
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                ),
                delegate: SliverChildBuilderDelegate(
                  childCount: 6,
                  (context, index) => GestureDetector(
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (c) {
                        return ProductDetailsView(
                            productImage: 'assets/test/test.jpg');
                      }));
                    },
                    child: CardItem(
                      image: 'assets/test/test.jpg',
                      text: 'cheese burger',
                      desc: 'wendys burger',
                      rate: '4.9',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FoodCategory extends StatelessWidget {
  final int selectedIndex;
  final List<String> categories;
  final ValueChanged<int>? onChanged;

  const FoodCategory({
    super.key,
    required this.selectedIndex,
    required this.categories,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const Gap(8),
        itemBuilder: (context, index) {
          final isSelected = index == selectedIndex;
          return GestureDetector(
            onTap: () {
              if (onChanged != null) onChanged!(index);
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.grey.shade200,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Center(
                child: Text(
                  categories[index],
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
