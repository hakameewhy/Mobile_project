import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String username = '';
  String password = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 2, 127, 190),
        title: const Text("Login"),
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text("Form Login", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 16),

            // TextField untuk Username
            TextField(
              controller: usernameController,
              maxLength: 15,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
                labelText: "Username",
                hintText: "Silahkan masukkan Username",
                helperText: "Masukkan hanya 15 karakter saja",
              ),
            ),
            const SizedBox(height: 16),

            // TextField untuk Password
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.lock),
                border: OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
                labelText: "Password",
                hintText: "Silahkan masukkan password",
              ),
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                setState(() {
                  username = usernameController.text;
                  password = passwordController.text;
                });

                // Cetak ke debug console
                print("Username: $username");
                print("Password: $password");
              },
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.login),
                  SizedBox(width: 8),
                  Text("Login"),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Center(
              child: Text(
                "Username: $username",
                style: const TextStyle(fontSize: 16),
              ),
            ),
            Center(
              child: Text(
                "Password: $password",
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
