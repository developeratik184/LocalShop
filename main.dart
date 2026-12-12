import 'package:flutter/material.dart';

void main() => runApp(const LocalShopApp());

class LocalShopApp extends StatelessWidget {
  const LocalShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LocalShop',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF087C50)),
        scaffoldBackgroundColor: const Color(0xFFF5F7F5),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const categories = <List<String>>[
    ['🛒', 'মুদি দোকান'], ['👕', 'কাপড়'], ['💊', 'ফার্মেসি'], ['📱', 'ইলেকট্রনিক্স'],
    ['📚', 'স্টেশনারি'], ['🥬', 'ফল ও সবজি'], ['🍔', 'রেস্টুরেন্ট'], ['💄', 'কসমেটিকস'],
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF087C50),
        foregroundColor: Colors.white,
        title: const Text('LocalShop', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('আপনার এলাকার সব দোকান, এক অ্যাপে।',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('আপনার কাছের দোকান ও পণ্য খুঁজে নিন'),
          const SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'দোকান বা পণ্য খুঁজুন',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 22),
          const Text('ক্যাটাগরি', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4, childAspectRatio: .85, crossAxisSpacing: 8, mainAxisSpacing: 8,
            ),
            itemBuilder: (context, index) => Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(categories[index][0], style: const TextStyle(fontSize: 27)),
                  const SizedBox(height: 6),
                  Text(categories[index][1], textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 11)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 22),
          const Text('জনপ্রিয় দোকান', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          const ShopTile(icon: '🏪', name: 'রহিম স্টোর', detail: 'মুদি দোকান • নমুনা দোকান'),
          const ShopTile(icon: '🥦', name: 'ফ্রেশ বাজার', detail: 'ফল ও সবজি • নমুনা দোকান'),
          const ShopTile(icon: '💊', name: 'হেলথ কেয়ার ফার্মেসি', detail: 'ফার্মেসি • নমুনা দোকান'),
          const SizedBox(height: 16),
          const Text(
            'এটি LocalShop-এর প্রাথমিক ডেমো। দোকান, পণ্য, অর্ডার ও লগইন ফিচার পরে যুক্ত করা হবে।',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'হোম'),
          NavigationDestination(icon: Icon(Icons.category_outlined), label: 'ক্যাটাগরি'),
          NavigationDestination(icon: Icon(Icons.shopping_cart_outlined), label: 'কার্ট'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'অর্ডার'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'প্রোফাইল'),
        ],
      ),
    );
  }
}

class ShopTile extends StatelessWidget {
  final String icon;
  final String name;
  final String detail;

  const ShopTile({super.key, required this.icon, required this.name, required this.detail});

  @override
  Widget build(BuildContext context) => Card(
        color: Colors.white,
        child: ListTile(
          leading: CircleAvatar(
            backgroundColor: const Color(0xFFE6F3EC),
            child: Text(icon),
          ),
          title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: Text(detail),
          trailing: const Icon(Icons.chevron_right),
        ),
      );
}
