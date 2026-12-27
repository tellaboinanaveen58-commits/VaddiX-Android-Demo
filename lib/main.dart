import 'package:flutter/material.dart';

void main() {
  runApp(const VaddiXApp());
}

class VaddiXApp extends StatelessWidget {
  const VaddiXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VaddiX',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
        ),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final id = TextEditingController();
  final password = TextEditingController();

  String role = 'Customer';

  void login() {
    bool valid = role == 'Admin'
        ? id.text == 'admin' && password.text == 'admin123'
        : id.text == 'customer' && password.text == '123456';

    if (valid) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => Dashboard(role: role),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Invalid Demo Login Details'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              const Icon(
                Icons.account_balance_wallet,
                size: 80,
                color: Colors.green,
              ),
              const Text(
                'VaddiX',
                style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text('Welcome to VaddiX Demo'),
              const SizedBox(height: 30),

              SegmentedButton<String>(
                segments: const [
                  ButtonSegment(
                    value: 'Customer',
                    label: Text('Customer'),
                  ),
                  ButtonSegment(
                    value: 'Admin',
                    label: Text('Admin'),
                  ),
                ],
                selected: {role},
                onSelectionChanged: (value) {
                  setState(() => role = value.first);
                },
              ),

              const SizedBox(height: 20),

              TextField(
                controller: id,
                decoration: const InputDecoration(
                  labelText: 'User ID',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 15),

              TextField(
                controller: password,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: login,
                  child: const Text('LOGIN'),
                ),
              ),

              const SizedBox(height: 20),
              const Text('Admin: admin / admin123'),
              const Text('Customer: customer / 123456'),
              const Text(
                'Demo only. No real loans or payments.',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class Dashboard extends StatelessWidget {
  final String role;

  const Dashboard({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VaddiX Dashboard'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Welcome $role!',
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),

          const Card(
            child: ListTile(
              leading: Icon(Icons.stars),
              title: Text('Daily Login Reward'),
              subtitle: Text('2 Coins'),
            ),
          ),

          const Card(
            child: ListTile(
              leading: Icon(Icons.speed),
              title: Text('Credit Score Preference'),
              subtitle: Text('750+ (Demo only)'),
            ),
          ),

          const Card(
            child: ListTile(
              leading: Icon(Icons.calculate),
              title: Text('Loan Calculator'),
              subtitle: Text('Coming Soon'),
            ),
          ),

          const Card(
            child: ListTile(
              leading: Icon(Icons.history),
              title: Text('Payment History'),
              subtitle: Text('Demo Preview'),
            ),
          ),

          const Card(
            child: ListTile(
              leading: Icon(Icons.description),
              title: Text('Terms & Conditions'),
              subtitle: Text('Demo Preview'),
            ),
          ),
        ],
      ),
    );
  }
}
