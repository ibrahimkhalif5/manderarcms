import 'package:flutter/material.dart';

void main() {
  runApp(const ManderaRCMS());
}

class ManderaRCMS extends StatelessWidget {
  const ManderaRCMS({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mandera RCMS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.green,
        useMaterial3: false,
      ),
      home: const SplashScreen(),
    );
  }
}

/// SPLASH SCREEN with Fade-in (2 seconds) then to Login
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
    // After a short delay go to login
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (_, __, ___) => const LoginPage(),
          transitionsBuilder: (_, a, __, c) =>
              FadeTransition(opacity: a, child: c),
          transitionDuration: const Duration(milliseconds: 600),
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FadeTransition(
        opacity: _fadeAnim,
        child: Center(
          child: Image.asset(
            'assets/mdr.png',
            width: 200,
            height: 200,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}

/// LOGIN PAGE with Fade-in animation for content (2 seconds)
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnim;
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Simple local check for demo
  bool _isLoggingIn = false;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _fadeAnim = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _login() async {
    setState(() => _isLoggingIn = true);
    await Future.delayed(const Duration(seconds: 1)); // simulate auth
    setState(() => _isLoggingIn = false);
    // For demo, proceed regardless of credentials
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => const HomePage(),
        transitionsBuilder: (_, a, __, c) =>
            FadeTransition(opacity: a, child: c),
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: FadeTransition(
            opacity: _fadeAnim,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/mdr.png', width: 140, height: 140),
                const SizedBox(height: 12),
                const Text(
                  'Mandera County Revenue Collection POS',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 28),
                TextField(
                  controller: usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size.fromHeight(48),
                  ),
                  onPressed: _isLoggingIn ? null : _login,
                  child: _isLoggingIn
                      ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.0,
                      color: Colors.white,
                    ),
                  )
                      : const Text('Login'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// HOME PAGE (restored original grid UI) with logo, title, profile & logout icons
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget _buildMenuCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        child: Container(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 44, color: Colors.green.shade700),
              const SizedBox(height: 12),
              Text(title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 8,
        title: Row(
          children: [
            Image.asset('assets/mdr.png', width: 38, height: 38),
            const SizedBox(width: 10),
            const Text('Home', style: TextStyle(fontSize: 20)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: 'Profile',
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (c) => const ProfilePage()));
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  pageBuilder: (_, __, ___) => const LoginPage(),
                  transitionsBuilder: (_, a, __, c) =>
                      FadeTransition(opacity: a, child: c),
                  transitionDuration: const Duration(milliseconds: 500),
                ),
              );
            },
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.count(
          crossAxisCount: 2,
          childAspectRatio: 1.05,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: [
            _buildMenuCard(
              icon: Icons.credit_card,
              title: 'Structured',
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const StructuredPaymentsPage()));
              },
            ),
            _buildMenuCard(
              icon: Icons.verified,
              title: 'Verify',
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const VerifyPage()));
              },
            ),
            _buildMenuCard(
              icon: Icons.history,
              title: 'History',
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const HistoryPage()));
              },
            ),
            _buildMenuCard(
              icon: Icons.attach_money,
              title: 'Submit Money',
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SubmitMoneyPage()));
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Structured Payments Page (keeps the same nice card UI)
class StructuredPaymentsPage extends StatelessWidget {
  const StructuredPaymentsPage({super.key});

  Widget _buildScheduleCard(
      {required String title, required String number, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        elevation: 3,
        child: Container(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600, color: Colors.green)),
              const SizedBox(height: 12),
              CircleAvatar(
                radius: 26,
                backgroundColor: Colors.green,
                child: Text(number, style: const TextStyle(color: Colors.white, fontSize: 18)),
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Structured Payments'),
        leading: const BackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          children: [
            _buildScheduleCard(
              title: 'Schedule 1',
              number: '1',
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ScheduleOnePage()));
              },
            ),
            _buildScheduleCard(
              title: 'Schedule 3',
              number: '3',
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ScheduleThreePage()));
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Schedule 1 - ListView of departments / items
class ScheduleOnePage extends StatelessWidget {
  const ScheduleOnePage({super.key});

  static const List<String> scheduleItems = [
    'FINANCE AND ECONOMIC PLANNING',
    'AGRICULTURE, LIVESTOCK AND FISHERIES',
    'AGRICULTURAL PRODUCE CESS',
    'DETAINED ROAMING ANIMALS',
    'ENVIRONMENT, WATER AND NATURAL RESOURCES',
    'ROYALTIES/QUARRYING',
    'WASTE DISPOSAL',
    'PUBLIC HEALTH DEPARTMENT',
    'EDUCATION, CULTURE, YOUTH AND SOCIAL SERVICES',
    'LAND, PHYSICAL PLANNING AND HOUSING PROPERTY TAX',
    'BUILDING PLAN APPROVAL',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Schedule 1 Items'),
        leading: const BackButton(),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        itemCount: scheduleItems.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green,
                child: Text('${index + 1}', style: const TextStyle(color: Colors.white)),
              ),
              title: Text(scheduleItems[index]),
            ),
          );
        },
      ),
    );
  }
}

/// Schedule 3 - produce list with prices and receipt popup
class ScheduleThreePage extends StatefulWidget {
  const ScheduleThreePage({super.key});

  @override
  State<ScheduleThreePage> createState() => _ScheduleThreePageState();
}

class _ScheduleThreePageState extends State<ScheduleThreePage> {
  static const List<Map<String, String>> produceList = [
    {'item': 'Cabbages', 'price': '113'},
    {'item': 'Carrots', 'price': '64'},
    {'item': 'Cauliflower', 'price': '50'},
    {'item': 'Chilies', 'price': '10'},
    {'item': 'Cow Peas', 'price': '50'},
    {'item': 'Dry Maize', 'price': '90'},
    {'item': 'Finger Millet', 'price': '90'},
    {'item': 'Horticulture', 'price': '125'},
    {'item': 'Legumes', 'price': '20'},
  ];

  void _showItemDialog(String item, int price) {
    final TextEditingController qtyController =
    TextEditingController(text: '1');
    String paymentType = 'Cash';
    double total = price.toDouble();

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(builder: (context, setState) {
          void calculateTotal() {
            final qty = int.tryParse(qtyController.text) ?? 1;
            setState(() => total = (qty * price) as double);
          }

          return AlertDialog(
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.green)),
                Text('Ksh $price / Bag',
                    style: const TextStyle(fontSize: 14, color: Colors.black54)),
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Quantity',
                      style:
                      TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.remove_circle_outline),
                        onPressed: () {
                          int qty = int.tryParse(qtyController.text) ?? 1;
                          if (qty > 1) {
                            qtyController.text = (qty - 1).toString();
                            calculateTotal();
                          }
                        },
                      ),
                      Expanded(
                        child: TextField(
                          controller: qtyController,
                          textAlign: TextAlign.center,
                          keyboardType: TextInputType.number,
                          onChanged: (_) => calculateTotal(),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline),
                        onPressed: () {
                          int qty = int.tryParse(qtyController.text) ?? 1;
                          qtyController.text = (qty + 1).toString();
                          calculateTotal();
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  const Text('Payment Method',
                      style:
                      TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Cash'),
                          value: 'Cash',
                          groupValue: paymentType,
                          onChanged: (val) {
                            setState(() => paymentType = val!);
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<String>(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('MPESA'),
                          value: 'MPESA',
                          groupValue: paymentType,
                          onChanged: (val) {
                            setState(() => paymentType = val!);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text('Total: Ksh ${total.toStringAsFixed(0)}',
                      style: const TextStyle(
                          fontSize: 17,
                          color: Colors.green,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel',
                    style: TextStyle(color: Colors.redAccent)),
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.print, color: Colors.white),
                label: const Text('Print Receipt'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text(
                        'Receipt printed for $item (Qty: ${qtyController.text}) - Total: Ksh ${total.toStringAsFixed(0)} via $paymentType'),
                    backgroundColor: Colors.green,
                  ));
                },
              ),
            ],
          );
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Schedule 3 Items'),
        leading: const BackButton(),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        itemCount: produceList.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final item = produceList[index];
          return Card(
            elevation: 2,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green,
                child: Text('${index + 1}',
                    style: const TextStyle(color: Colors.white)),
              ),
              title: Text(item['item']!),
              subtitle: Text('Ksh ${item['price']} / Bag'),
              onTap: () => _showItemDialog(item['item']!, int.parse(item['price']!)),
            ),
          );
        },
      ),
    );
  }
}


/// Submit Money page with MPESA instructions & fields
class SubmitMoneyPage extends StatelessWidget {
  const SubmitMoneyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Submit Collection'),
        leading: const BackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('You May:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Amount', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 10),
            TextField(
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone Number', prefixText: '+254', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('OR You may:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 8),
            const Text('1. Open MPESA Paybill option'),
            const Text('2. Enter MPESA Paybill: 217222'),
            const Text('3. Account Number: A/34085515'),
            const Text('4. Send Payment'),
          ],
        ),
      ),
    );
  }
}

/// Verify page listing verification options
class VerifyPage extends StatelessWidget {
  const VerifyPage({super.key});

  static const List<String> verifyOptions = [
    'Parking',
    'Business Permit',
    'Receipt',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Verify'),
        leading: const BackButton(),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        itemCount: verifyOptions.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          return Card(
            elevation: 2,
            child: ListTile(
              leading: const Icon(Icons.verified, color: Colors.green),
              title: Text(verifyOptions[index]),
            ),
          );
        },
      ),
    );
  }
}

/// History page - statement with start/end date fields and entries
class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder list - replace with dynamic collection history later
    const historyEntries = [
      {'ts': '2025-10-31 07:05:13', 'ref': '(1761883513095kkM)', 'amount': 'Ksh 0'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Collection History'),
        leading: const BackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Statement', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            Row(
              children: const [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Select Start Date', border: OutlineInputBorder()),
                  ),
                ),
                SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(labelText: 'Select End Date', border: OutlineInputBorder()),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text('Total: 0 Ksh', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: historyEntries.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final e = historyEntries[index];
                  return Card(
                    child: ListTile(
                      title: Text('${e['ts']} - ${e['ref']}'),
                      trailing: Text(e['amount']!),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}

/// Simple Profile page placeholder
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        leading: const BackButton(),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text('Ibrahim Khalif Ali', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 8),
            Text('ICT Officer - Mandera County Government'),
            SizedBox(height: 8),
            Text('ID No: 34885015'),
            SizedBox(height: 8),
            Text('Personal No: 21299009271'),
          ],
        ),
      ),
    );
  }
}
