import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

class AuthService {
  late final Dio _dio;

  AuthService() {
    // 1. Configuración Base del Cliente HTTP
    _dio = Dio(
      BaseOptions(
        baseUrl: dotenv.env['API_BASE_URL'] ?? '',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'x-api-key': dotenv.env['API_KEY'], // Tu llave de seguridad
        },
      ),
    );

    // 2. INTERCEPTOR (EL ESPÍA) - Esto te mostrará TODO en consola
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          print('--------------------------------------------------');
          print('🌐 PETICIÓN SALIENTE: ${options.method} ${options.path}');
          print('📤 Data: ${options.data}');
          print('🔑 Headers: ${options.headers}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          print('✅ RESPUESTA RECIBIDA [${response.statusCode}]');
          print('📥 Data: ${response.data}');
          print('--------------------------------------------------');
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          print('❌ ERROR HTTP [${e.response?.statusCode}]');
          print('🚫 Mensaje: ${e.response?.data}');
          print('🐛 Error Técnico: ${e.message}');
          print('--------------------------------------------------');
          return handler.next(e);
        },
      ),
    );
  }

  // Método de Login
  Future<Map<String, dynamic>?> login(String email, String password) async {
    try {
      final response = await _dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      // Si llegamos aquí, es un 200 OK (Dio lanza error si es 400/500)
      return response.data;
    } on DioException catch (e) {
      // Manejo de errores simples para la UI
      if (e.response != null) {
        throw Exception(e.response?.data['message'] ?? 'Error en el servidor');
      } else {
        throw Exception('Error de conexión. Revisa tu internet.');
      }
    }
  }
}
