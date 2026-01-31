import 'package:flutter/material.dart';

class DeliveryScreen extends StatefulWidget {
  const DeliveryScreen({super.key});

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  final List<String> tasks = [
    'Order Received',
    'Preparing Coffee',
    'On the Way',
    'Delivered',
  ];

  late List<bool> completed;

  @override
  void initState() {
    super.initState();
    completed = List.generate(tasks.length, (index) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Delivery'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 3,
            child: Image.asset(
              'assets/images/map.png',
              fit: BoxFit.cover,
              width: double.infinity,
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Image.asset('assets/icons/driver.png', height: 40),
                const SizedBox(width: 12),
                const Text(
                  '10 minutes left',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              alignment: Alignment.centerLeft,
              child: const Text('Select Location'),
            ),
          ),

          const SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: List.generate(tasks.length * 2 - 1, (index) {
                if (index.isEven) {
                  int taskIndex = index ~/ 2;
                  return Column(
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: completed[taskIndex]
                            ? Colors.green
                            : Colors.grey.shade400,
                        child: completed[taskIndex]
                            ? const Icon(Icons.check, color: Colors.white, size: 20)
                            : null,
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: 70,
                        child: Text(
                          tasks[taskIndex],
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  );
                } else {
                  return Expanded(
                    child: Container(
                      height: 4,
                      color: Colors.grey.shade400,
                    ),
                  );
                }
              }),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
