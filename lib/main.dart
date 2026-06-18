import 'package:flutter/material.dart';
import 'package:logindeber/view/ventanalogin.dart';
import 'package:logindeber/view/ventanaprincipal.dart';
import 'package:logindeber/view/ventanaregistrar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Este widget es la raíz de la aplicación.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Login App',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const VentanaLogin(),
        '/principal': (context) => const VentanaPrincipal(),
        '/registro': (context) => const VentanaRegistro(),
      },
    );
  }
}
