// lib/models/item.dart
class Item {
  final String? id;
  final String usuario;
  final String contrasena;

  Item({this.id, required this.usuario, required this.contrasena});

  factory Item.fromMap(Map<String, dynamic> map, String id) {
    return Item(
      id: id,
      usuario: map['usuario'] ?? '',
      contrasena: map['contraseña'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'usuario': usuario, 'contraseña': contrasena};
  }
}