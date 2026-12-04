import '../dominio/categoria.dart';
import '../dominio/planificador.dart';
import '../dominio/puerto.dart';

class PuertoWeb implements PuertoNotificaciones {
  void Function(String? payload)? _alTocar;

  @override
  Future<void> inicializar() async {}

  @override
  Future<bool> notificacionesActivas() async => true;

  @override
  Future<bool> pedirPermiso() async => true;

  @override
  Future<void> programar(PlanNotificacion plan) async {}

  @override
  Future<void> cancelar(int id) async {}

  @override
  Future<void> mostrarAhora({
    required int id,
    required String titulo,
    required String cuerpo,
    required Categoria categoria,
    required String payload,
  }) async {}

  @override
  Future<String?> payloadDeLanzamiento() async => null;

  @override
  void escucharToques(void Function(String? payload) alTocar) {
    _alTocar = alTocar;
  }

  @override
  Future<void> abrirAjustes() async {}
}
