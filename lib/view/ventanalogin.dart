import 'package:flutter/material.dart';

class VentanaLogin extends StatefulWidget {
  const VentanaLogin({super.key});

  @override
  State<VentanaLogin> createState() => _VentanaLoginState();
}

class _VentanaLoginState extends State<VentanaLogin> {
  String email = '';
  String password = '';
  bool ocultar = true;
  bool errorLogin = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/fondo.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Container(
              width: 360,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.92),
                borderRadius: BorderRadius.circular(25),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black45,
                    blurRadius: 15,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.lock_outline,
                    size: 75,
                    color: Colors.blueAccent,
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Joel Quimis,Guillerno Dominguez, Edwin Salazar,Allam Sanchez',

                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),

                  const Text(
                    'Sistema de Acceso',
                    style: TextStyle(fontSize: 12, color: Colors.black54),
                  ),

                  const SizedBox(height: 25),

                  TextField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Correo electrónico',
                      prefixIcon: const Icon(Icons.email),
                      errorText: errorLogin
                          ? 'Correo o clave incorrectos'
                          : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onChanged: (value) {
                      email = value;
                    },
                  ),

                  const SizedBox(height: 18),

                  TextField(
                    obscureText: ocultar,
                    keyboardType: TextInputType.visiblePassword,
                    decoration: InputDecoration(
                      labelText: 'Clave de acceso',
                      prefixIcon: const Icon(Icons.lock),
                      errorText: errorLogin
                          ? 'Correo o clave incorrectos'
                          : null,
                      suffixIcon: IconButton(
                        icon: Icon(
                          ocultar ? Icons.visibility : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() {
                            ocultar = !ocultar;
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onChanged: (value) {
                      password = value;
                    },
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: validarInicio,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        'Ingresar',
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/registro');
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(
                          color: Colors.blueAccent,
                          width: 2,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        'Registrarse',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.blueAccent,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void validarInicio() {
    if (email.trim() == 'admin@gmail.com' && password.trim() == '12345') {
      setState(() {
        errorLogin = false;
      });

      print('Acceso concedido');
      Navigator.pushNamed(context, '/principal');
    } else {
      setState(() {
        errorLogin = true;
      });
      print('Acceso denegado');
    }
  }
}
