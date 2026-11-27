import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyPage(),
    );
  }
}

class MyPage extends StatelessWidget {
  const MyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Text(
              'Center',
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF3474F6),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 38,
                        backgroundColor: Colors.white,
                        child: Icon(
                          Icons.person,
                          size: 45,
                          color: Colors.grey,
                        ),
                      ),
                      const SizedBox(width: 15),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Mausam Rayamajhi',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'A trendsetter',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.edit, color: Colors.white),
                    ],
                  ),

                  const SizedBox(height: 25),

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          Text('846', style: TextStyle(color: Colors.white, fontSize: 22)),
                          Text('Collect', style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                      Column(
                        children: [
                          Text('51', style: TextStyle(color: Colors.white, fontSize: 22)),
                          Text('Attention', style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                      Column(
                        children: [
                          Text('267', style: TextStyle(color: Colors.white, fontSize: 22)),
                          Text('Track', style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                      Column(
                        children: [
                          Text('39', style: TextStyle(color: Colors.white, fontSize: 22)),
                          Text('Coupons', style: TextStyle(color: Colors.white70)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Icon(Icons.account_balance_wallet, size: 30),
                    SizedBox(height: 8),
                    Text('Wallet'),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.local_shipping, size: 30),
                    SizedBox(height: 8),
                    Text('Delivery'),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.message, size: 30),
                    SizedBox(height: 8),
                    Text('Message'),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.monetization_on, size: 30),
                    SizedBox(height: 8),
                    Text('Service'),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 45),

            setting(Icons.location_on, Colors.deepPurple, 'Address',
                'Ensure your harvesting address'),
            setting(Icons.lock, Colors.pink, 'Privacy',
                'System permission change'),
            setting(Icons.layers, Colors.orange, 'General',
                'Basic functional settings'),
            setting(Icons.notifications, Colors.teal, 'Notification',
                'Take over the news in time'),
          ],
        ),
      ),
    );
  }

  Widget setting(IconData icon, Color color, String title, String subtitle) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: const [
          BoxShadow(
            color: Color(0xFFDDE3FF),
            blurRadius: 20,
            spreadRadius: 3,
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 18, color: Colors.grey),
        ],
      ),
    );
  }
}