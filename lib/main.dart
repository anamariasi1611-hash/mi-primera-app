// lib/main.dart
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Primera App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, String>> _items = [];
  final _usuarioController = TextEditingController();
  final _passwordController = TextEditingController();

  void _agregarItem() {
    if (_usuarioController.text.isNotEmpty && _passwordController.text.isNotEmpty) {
      setState(() {
        _items.add({
          'usuario': _usuarioController.text,
          'contraseña': _passwordController.text,
        });
      });
      _usuarioController.clear();
      _passwordController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mi Primera App')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(controller: _usuarioController, decoration: const InputDecoration(labelText: 'Usuario')),
                TextField(controller: _passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'Contraseña')),
                const SizedBox(height: 20),
                ElevatedButton(onPressed: _agregarItem, child: const Text('Registrar')),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (context, i) => ListTile(
                title: Text(_items[i]['usuario']!),
                subtitle: Text('Contraseña: ${_items[i]['contraseña']}'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}