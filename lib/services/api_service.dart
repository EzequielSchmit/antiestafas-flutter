import 'dart:convert';

import 'package:antiestafas_client/model/payment.dart';
import "package:http/http.dart" as http;

class ApiService {

  static final ApiService _instance = ApiService._internal();
  ApiService._internal();
  factory ApiService() => _instance;

  final String _urlBase = "https://antiestafas-mp.onrender.com";

  String? _password;

  Future<bool> iniciarSesion(String password) async {
    //Supongamos que es correcta la contraseña ingresada (despues implemento el chequeo con el servidor)
    final response = await http.get(
      Uri.parse("$_urlBase/api/password-check"),
      headers: {
        "x-api-key": password,
        "Content-Type": "application/json",
      }
    );

    if (response.statusCode == 200){
      _password = password;
      return true;
    }
    return false;
  }

  void cerrarSesion() {
    _password = null;
  }

  Future<List<Payment>> getUltimosPagos() async {

    if (_password == null) {
      throw Exception("Error. Sesión no iniciada.");
    }
    final response = await http.get(
      Uri.parse("$_urlBase/api/ultimos-pagos"),
      headers: {
        "x-api-key": _password!,
        "Content-Type": "application/json",
      }
    );

    if (response.statusCode == 200) {
      List<dynamic> body = json.decode(response.body);
      return body.map((dynamic element) => Payment.fromJson(element)).toList();
    } else {
      throw Exception("Error del servidor: ${response.statusCode}");
    }
    
  }

}