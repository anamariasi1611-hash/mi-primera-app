import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _usuarioController = TextEditingController();
  final _contrasenaController = TextEditingController();

  final CollectionReference _itemsRef = FirebaseFirestore.instance.collection('usuarios'); // nombre de colección

  Future<void> _agregarItem() async {
    if (_usuarioController.text.isNotEmpty && _contrasenaController.text.isNotEmpty) {
      await _itemsRef.add({
        'usuario': _usuarioController.text,
        'contrasena': _contrasenaController.text,
        'timestamp': FieldValue.serverTimestamp(),
      });
      _usuarioController.clear();
      _contrasenaController.clear();
    }
  }

  Future<void> _eliminarItem(String id) async {
    await _itemsRef.doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro Firebase')),
      body: Column(
        children: [
          // Formulario
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(controller: _usuarioController, decoration: const InputDecoration(labelText: 'Usuario')),
                TextField(controller: _contrasenaController, obscureText: true, decoration: const InputDecoration(labelText: 'Contraseña')),
                const SizedBox(height: 20),
                ElevatedButton(onPressed: _agregarItem, child: const Text('Registrar')),
              ],
            ),
          ),

          // Lista en tiempo real
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: _itemsRef.orderBy('timestamp', descending: true).snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) return const Text('Error al cargar datos');
                if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());

                final docs = snapshot.data!.docs;
                return ListView.builder(
                  itemCount: docs.length,
                  itemBuilder: (ctx, i) {
                    final item = Item.fromMap(docs[i].data() as Map<String, dynamic>, docs[i].id);
                    return ListTile(
                      title: Text(item.usuario),
                      subtitle: Text('Contraseña: ${item.contrasena}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _eliminarItem(item.id!),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}