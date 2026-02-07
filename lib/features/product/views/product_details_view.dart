import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:my_app/core/constants/app_colors.dart';
import 'package:my_app/shared/custom_button.dart';
import 'package:my_app/shared/custom_text.dart';
import 'package:gap/gap.dart';

class ProductDetailsView extends StatefulWidget {
  const ProductDetailsView({super.key, required this.productImage});
  final String productImage;

  @override
  State<ProductDetailsView> createState() => _ProductDetailsViewState();
}

class ToppingModel {
  final String name;
  final String image;
  ToppingModel({required this.name, required this.image});

  static fromJson(topping) {}
}

class ProductRepo {
  Future<List<ToppingModel>> getToppings() async {
    // return empty list by default; replace with real implementation or import your repo
    return <ToppingModel>[];
  }

  Future<List<ToppingModel>> getOptions() async {
    return <ToppingModel>[];
  }

  Future getProducts() async {}
}

class Skeletonizer extends StatelessWidget {
  final bool enabled;
  final Widget child;
  const Skeletonizer({required this.enabled, required this.child, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;
    return Stack(
      children: [
        child,
        Positioned.fill(
            child: Container(color: Colors.grey.shade200.withOpacity(0.6))),
      ],
    );
  }
}

class SpicySlider extends StatelessWidget {
  final double value;
  final String img;
  final ValueChanged<double>? onChanged;
  const SpicySlider(
      {required this.value, required this.img, this.onChanged, Key? key})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 180,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.grey.shade100,
            image: img.isNotEmpty
                ? DecorationImage(image: NetworkImage(img), fit: BoxFit.cover)
                : null,
          ),
        ),
        Slider(
          value: value,
          onChanged: onChanged ?? (_) {},
          min: 0.0,
          max: 1.0,
        ),
      ],
    );
  }
}

class ToppingCard extends StatelessWidget {
  final Color color;
  final String title;
  final String imageUrl;
  final VoidCallback? onAdd;
  const ToppingCard({
    required this.color,
    required this.title,
    required this.imageUrl,
    this.onAdd,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onAdd,
      child: Container(
        width: 90,
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            if (imageUrl.isNotEmpty)
              Image.network(imageUrl, height: 50, width: 50, fit: BoxFit.cover),
            const SizedBox(height: 6),
            Text(title, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _ProductDetailsViewState extends State<ProductDetailsView> {
  double value = 0.5;
  int? selectedToppingIndex;

  List<ToppingModel>? toppings;
  List<ToppingModel>? options;

  ProductRepo productRepo = ProductRepo();
  Future<void> getToppings() async {
    final res = await productRepo.getToppings();
    setState(() {
      toppings = res;
    });
  }

  Future<void> getOptions() async {
    final res = await productRepo.getOptions();
    setState(() {
      options = res;
    });
  }

  @override
  void initState() {
    getToppings();
    getOptions();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: widget.productImage.isEmpty,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          scrolledUnderElevation: 0.0,
          toolbarHeight: 18,
          leading: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Icon(Icons.arrow_circle_left_outlined,
                size: 20, color: AppColors.primary),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
          child: SingleChildScrollView(
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SpicySlider(
                  value: value,
                  img: widget.productImage,
                  onChanged: (v) => setState(() => value = v),
                ),
                const Gap(40),
                const CustomText(text: 'Toppings', size: 18),
                const Gap(10),
                SingleChildScrollView(
                  clipBehavior: Clip.none,
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(toppings?.length ?? 4, (index) {
                      final isSelected = selectedToppingIndex == index;
                      final topping = toppings?[index];
                      if (topping == null) {
                        return const CupertinoActivityIndicator();
                      }
                      return Padding(
                        padding: const EdgeInsets.only(right: 5),
                        child: ToppingCard(
                          color: isSelected
                              ? Colors.green.withOpacity(0.2)
                              : AppColors.primary.withOpacity(0.1),
                          title: topping.name,
                          imageUrl: topping.image,
                          onAdd: () =>
                              setState(() => selectedToppingIndex = index),
                        ),
                      );
                    }),
                  ),
                ),
                const Gap(25),
                const CustomText(text: 'Side Options', size: 18),
                const Gap(10),
                SingleChildScrollView(
                  clipBehavior: Clip.none,
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: List.generate(options?.length ?? 4, (index) {
                      final isSelected = selectedToppingIndex == index;

                      final option = options?[index];
                      if (option == null) {
                        return const CupertinoActivityIndicator();
                      }

                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ToppingCard(
                          color: isSelected
                              ? Colors.green.withOpacity(0.2)
                              : AppColors.primary.withOpacity(0.1),
                          imageUrl: option.image,
                          title: option.name,
                          onAdd: () =>
                              setState(() => selectedToppingIndex = index),
                        ),
                      );
                    }),
                  ),
                ),
                const Gap(200),
              ],
            ),
          ),
        ),
        bottomSheet: Container(
          height: 150,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                AppColors.primary.withOpacity(0.7),
                AppColors.primary,
                AppColors.primary,
                AppColors.primary,
                AppColors.primary,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                        text: 'Burger Price :', size: 15, color: Colors.white),
                    CustomText(
                        text: '\$ 18.9',
                        size: 20,
                        color: Colors.white,
                        weight: FontWeight.w700),
                  ],
                ),
                CustomButton(
                  widget: const Icon(CupertinoIcons.cart_badge_plus),
                  gap: 10,
                  height: 48,
                  color: Colors.white,
                  textColor: AppColors.primary,
                  text: 'Add To Cart',
                  onTap: () {},
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
