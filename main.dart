import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: Scaffold(
      //   appBar: AppBar(title: const Text('Expanded & Spacer Demo')),
      //   body: Padding(
      //     padding: const EdgeInsets.all(16.0),
      //     child: Column(
      //       children: const [
      //         ExpandedRowFlexDemo(),
      //         SizedBox(height: 20),
      //         ExpandedColumnFlexDemo(),
      //         SizedBox(height: 20),
      //         RowWithSpacerDemo(),
      //       ],
      //     ),
      //   ),
      // ),
      home: Scaffold(
        appBar: AppBar(title: const Text('User Profile Card')),
        body: const Center(
          child: UserProfileCard(),
        ),
      ),
    );
  }
}

class UserProfileCard extends StatelessWidget {
  const UserProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: 300,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 30,
                child: Text(
                  'A',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'User Name',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 4),
                    Text(
                      '@username',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Bio text
          const Text(
            'A short bio about the user goes here. '
            'It can be one or two lines long.',
          ),
          const SizedBox(height: 16),
          // Buttons row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(
                onPressed: () {},
                child: const Text('Follow'),
              ),
              ElevatedButton(
                onPressed: () {},
                child: const Text('Message'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ExpandedRowFlexDemo extends StatelessWidget {
  const ExpandedRowFlexDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Row with Expanded (flex)'),
        Row(
          children: <Widget>[
            Expanded(
              flex: 1,
              child: Container(height: 50, color: Colors.red),
            ),
            Expanded(
              flex: 2,
              child: Container(height: 50, color: Colors.green),
            ),
          ],
        ),
      ],
    );
  }
}

class ExpandedColumnFlexDemo extends StatelessWidget {
  const ExpandedColumnFlexDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Column with Expanded (flex)'),
        SizedBox(
          height: 150,
          child: Column(
            children: <Widget>[
              Expanded(
                flex: 1,
                child: Container(color: Colors.red),
              ),
              Expanded(
                flex: 2,
                child: Container(color: Colors.green),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class RowWithSpacerDemo extends StatelessWidget {
  const RowWithSpacerDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Row with Spacer'),
        Row(
          children: <Widget>[
            Container(width: 50, height: 50, color: Colors.red),
            const Spacer(),
            Container(width: 50, height: 50, color: Colors.green),
          ],
        ),
      ],
    );
  }
}

class PasswordFieldDemo extends StatefulWidget {
  const PasswordFieldDemo({super.key});

  @override
  State<PasswordFieldDemo> createState() => _PasswordFieldDemoState();
}

class _PasswordFieldDemoState extends State<PasswordFieldDemo> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TextField Example')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              obscureText: true,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Enter your password',
                icon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                print('Password entered: ${_controller.text}');
              },
              child: const Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}

class MyColumnRow extends StatelessWidget {
  const MyColumnRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Stars Column')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const <Widget>[
          Icon(Icons.star, size: 50),
          Icon(Icons.star, size: 50),
          Icon(Icons.star, size: 50),
          Icon(Icons.star, size: 50),
          Icon(Icons.star, size: 50),
        ],
      ),
    );
  }
}

class MyContainer extends StatelessWidget {
  const MyContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20.0),
      padding: const EdgeInsets.all(16.0),
      height: 150,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.redAccent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Icon(
        Icons.home,
        color: Colors.white,
        size: 40,
      ),
    );
  }
}
