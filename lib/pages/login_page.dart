import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'guardia_page.dart';  // Importa la nueva vista de Guardia

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _isLoading = false;
  String _errorMessage = '';

  // Función para hacer la solicitud HTTP de login
  Future<void> _login() async {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isLoading = true;
        _errorMessage = '';
      });

      // final String url = 'http://127.0.0.1:8000/api/auth/login/';
      final String url = 'http://10.50.92.160:8000/api/auth/login/';
      // final String url = 'http://192.168.100.7:8000/api/auth/login/';
      final Map<String, String> headers = {
        'Content-Type': 'application/json',
      };

      final Map<String, String> body = {
        'username': _usernameController.text,
        'password': _passwordController.text,
      };

      try {
        // Realizamos la solicitud POST
        final response = await http.post(
          Uri.parse(url),
          headers: headers,
          body: json.encode(body),
        );

        if (response.statusCode == 200) {
          // Si la respuesta es exitosa, manejamos los datos
          final data = json.decode(response.body);
          final accessToken = data['access'];
          final refreshToken = data['refresh'];

          // Aquí podrías guardar los tokens o navegar a la pantalla de Guardia
          print('Access Token: $accessToken');
          print('Refresh Token: $refreshToken');

          // Navegar a la página de Guardia después del login exitoso
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => GuardiaPage()),
          );
        } else {
          setState(() {
            _errorMessage = 'Error de autenticación. Intenta de nuevo.';
          });
        }
      } catch (e) {
        setState(() {
          _errorMessage = 'Hubo un error al conectar con el servidor.';
        });
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Iniciar sesión'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextFormField(
                controller: _usernameController,
                decoration: InputDecoration(labelText: 'Correo o Usuario'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingrese un correo o usuario';
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.0),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(labelText: 'Contraseña'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingrese su contraseña';
                  }
                  return null;
                },
              ),
              SizedBox(height: 32.0),
              if (_isLoading) CircularProgressIndicator(),
              if (_errorMessage.isNotEmpty) 
                Text(
                  _errorMessage,
                  style: TextStyle(color: Colors.red),
                ),
              ElevatedButton(
                onPressed: _isLoading ? null : _login,
                child: Text('Ingresar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
