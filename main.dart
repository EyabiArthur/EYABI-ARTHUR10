import 'package:material_ui/material_ui.dart';

// ---------- Q1: named and default parameters ----------
double price({required double unit, required int quantity, double discount = 0}) {
  return unit * quantity * (1 - discount);
}

// ---------- Q2: nullable return ----------
String? findTown(String code) {
  const towns = {'YDE': 'Yaoundé', 'DLA': 'Douala', 'BFS': 'Bafoussam'};
  return towns[code];
}

// ---------- Q4: class and async function ----------
class Product {
  final String name;
  final double cost;
  const Product(this.name, this.cost);

  bool get isExpensive => cost > 500;
  String describe() => '$name costs $cost FCFA (expensive: $isExpensive)';
}

Future<String> loadMessage() async {
  await Future.delayed(const Duration(seconds: 1));
  return 'Loaded after one second';
}

// Runs Q1 to Q4. Output appears in the debug console.
Future<void> runDartExercises() async {
  // Q1
  print(price(unit: 100, quantity: 3));
  print(price(unit: 250, quantity: 4, discount: 0.1));
  print(price(unit: 500, quantity: 2, discount: 0.25));

  // Q2
  print(findTown('YDE') ?? 'Unknown town');
  print(findTown('XXX') ?? 'Unknown town');

  // Q3: where, map, fold
  final prices = [200, 450, 600, 800, 1000];
  print(prices.where((p) => p > 500).toList());
  print(prices.map((p) => (p * 1.1).round()).toList());
  print(prices.fold<int>(0, (sum, p) => sum + p));

  // Q4
  const product = Product('Headphones', 5000);
  print(product.describe());
  print(await loadMessage());
}

void main() {
  runDartExercises();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple), // Q5: seed colour
      home: const HomeScreen(),
    );
  }
}

// ---------- Q5: ProfileCard ----------
class ProfileCard extends StatelessWidget {
  final String name;
  final String role;
  const ProfileCard({super.key, required this.name, required this.role});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text(name),
        subtitle: Text(role),
      ),
    );
  }
}

// ---------- Q6, Q7, Q9: main screen ----------
// Q8: inspect any widget here with the Flutter inspector.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const items = [
    ('Report waste', 'Flag a full bin or dump site'),
    ('Locations', 'View collection points'),
    ('Attach photo', 'Add a picture to a report'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Waste Management')),
      body: Column(
        children: [
          // Q7: remove Expanded to cause the overflow, then put it back.
          const Padding(
            padding: EdgeInsets.all(12),
            child: Row(
              children: [
                Icon(Icons.info),
                SizedBox(width: 8),
                Expanded(
                  child: Text('Help keep your neighbourhood clean by reporting full bins and dump sites'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, i) =>
                  ProfileCard(name: items[i].$1, role: items[i].$2),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add_a_photo),
      ),
    );
  }
}
