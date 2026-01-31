import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import '../widgets/coffee_card.dart';
import '../models/coffee.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Coffee> coffees = [
    Coffee(
      image: 'assets/images/coffee1.png',
      title: 'Caffe Mocha',
      subtitle: 'Deep Foam',
      rating: '4.8',
      description: 'Rich chocolate flavor with smooth espresso.',
      priceBySize: {'S': 4.0, 'M': 4.53, 'L': 5.21},
    ),
    Coffee(
      image: 'assets/images/coffee3.png',
      title: 'Flat White',
      subtitle: 'Espresso',
      rating: '4.8',
      description: 'Smooth and creamy, perfect balance of milk and espresso.',
      priceBySize: {'S': 3.53, 'M': 4.0, 'L': 4.5},
    ),
    Coffee(
      image: 'assets/images/coffee2.png',
      title: 'Americano',
      subtitle: 'Black',
      rating: '4.6',
      description: 'Strong espresso with hot water, classic taste.',
      priceBySize: {'S': 3.61, 'M': 4.03, 'L': 4.59},
    ),
    Coffee(
      image: 'assets/images/coffee4.png',
      title: 'Hot Chocolate',
      subtitle: 'Chocolate',
      rating: '4.8',
      description: 'Rich chocolate flavor.',
      priceBySize: {'S': 3.70, 'M': 4.03, 'L': 4.41},
    ),
    Coffee(
      image: 'assets/images/coffee5.png',
      title: 'Cold Coffee',
      subtitle: 'Cold Foam',
      rating: '4.8',
      description: 'Smooth and creamy, perfect balance of milk and chocolate.',
      priceBySize: {'S': 3.73, 'M': 4.21, 'L': 4.86},
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF9F9F9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Location', style: TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 4),
              const Text('Location',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 16),

              /// Search bar
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search coffee',
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    height: 52,
                    width: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xffC67C4E),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.tune, color: Colors.white),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              Container(
                height: 150,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/promo.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: coffees.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: .68,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final coffee = coffees[index];
                  return CoffeeCard(
                    coffee: coffee,
                    onTap: () => Get.toNamed(AppRoutes.detail, arguments: coffee),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
