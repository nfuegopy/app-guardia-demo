import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class JornadasService {
  late final Dio _dio;

  JornadasService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: dotenv.env['API_BASE_URL'] ?? '',
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': dotenv.env['API_KEY'],
        },
      ),
    );
  }

  // Método para Iniciar Turno
  Future<Map<String, dynamic>?> iniciarTurno(
    int usuarioId,
    double lat,
    double long,
  ) async {
    try {
      final response = await _dio.post(
        '/jornadas/iniciar',
        data: {
          "usuario_id": usuarioId,
          "latitud_inicio": lat,
          "longitud_inicio": long,
        },
      );

      return response.data;
    } on DioException catch (e) {
      throw Exception(e.response?.data['message'] ?? 'Error al iniciar turno');
    }
  }
}
