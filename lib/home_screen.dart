import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HomeScreen extends StatelessWidget {
  static const String routeName = 'HomeScreen';
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> banners = [
      "assets/images/shoopping1.jpg",
      "assets/images/sh3.jpg",
      "assets/images/sh2.png",
    ];

    final List<Map<String, dynamic>> products = [
      {"name": "Shirt", "price": "\$20", "image": "assets/images/shirt.jpg"},
      {"name": "Shoes", "price": "\$45", "image": "assets/images/shoes.jpg"},
      {"name": "Watch", "price": "\$80", "image": "assets/images/watch.jpg"},
      {"name": "Bag", "price": "\$35", "image": "assets/images/bag.jpg"},
    ];

    final List<Map<String, dynamic>> hotOffers = [
      {"name": "Hat", "price": "\$10", "image": "https://picsum.photos/200?hat"},
      {"name": "Sunglasses", "price": "\$15", "image": "https://picsum.photos/200?sunglasses"},
      {"name": "Jeans", "price": "\$25", "image": "https://picsum.photos/200?jeans"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.our_products),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,

      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Featured Products",style: Theme.of(context).textTheme.titleLarge,),
            SizedBox(
              height: 180,
              child: PageView.builder(
                itemCount: banners.length,
                itemBuilder: (ctx, index) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.asset(
                      banners[index],
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text(
                AppLocalizations.of(context)!.our_products,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.8,
              ),
              itemCount: products.length,
              itemBuilder: (ctx, index) {
                final product = products[index];
                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                        offset: Offset(2, 2),
                      )
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                          child: Image.asset(
                            product["image"],
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          product["name"],
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                      Text(
                        product["price"],
                        style:Theme.of(context).textTheme.bodySmall
                        ),
                      const SizedBox(height: 8),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Text(
                AppLocalizations.of(context)!.hot_offers,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            SizedBox(
              height: 200,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(12),
                itemCount: hotOffers.length,
                separatorBuilder: (_, __) => const SizedBox(width: 12),
                itemBuilder: (ctx, index) {
                  final offer = hotOffers[index];
                  return Container(
                    width: 140,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          offset: Offset(2, 2),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                            child: Image.network(
                              offer["image"],
                              fit: BoxFit.cover,
                              width: double.infinity,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text(
                            offer["name"],
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                        ),
                        Text(
                          offer["price"],
                          style:Theme.of(context).textTheme.bodySmall
                          ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
