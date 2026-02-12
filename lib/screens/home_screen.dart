// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import '../models/item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Item> _items = [];
  final _usuarioController = TextEditingController();
  final _passwordController = TextEditingController();

  void _agregarItem() {
    if (_usuarioController.text.isNotEmpty && _passwordController.text.isNotEmpty) {
      setState(() {
        _items.add(Item(
          usuario: _usuarioController.text,
          contrasena: _passwordController.text,
        ));
      });
      _usuarioController.clear();
      _passwordController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro con Modelo')),
      body: Column(
        children: [
          // Formulario igual que antes...
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(controller: _usuarioController, decoration: const InputDecoration(labelText: 'Usuario')),
                TextField(controller: _passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'Contraseña')),
                ElevatedButton(onPressed: _agregarItem, child: const Text('Registrar')),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (ctx, i) => ListTile(
                title: Text(_items[i].usuario),
                subtitle: Text('Contraseña: ${_items[i].contrasena}'),
              ),
            ),
          ),
        ],
      ),
    );
  }
}