import '../dominio/almacen.dart';

class AlmacenMemoria implements Almacen {
  final Map<String, String> _textos = {};
  final Map<String, bool> _booleanos = {};

  @override
  Future<String?> leerTexto(String clave) async => _textos[clave];

  @override
  Future<void> guardarTexto(String clave, String valor) async {
    _textos[clave] = valor;
  }

  @override
  Future<bool?> leerBool(String clave) async => _booleanos[clave];

  @override
  Future<void> guardarBool(String clave, bool valor) async {
    _booleanos[clave] = valor;
  }
}
