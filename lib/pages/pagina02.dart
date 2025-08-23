import 'package:flutter/material.dart';

// Segunda página de la aplicación.
class Pagina02 extends StatelessWidget {
  const Pagina02({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // El título de la página.
        title: const Text('Página 02'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            // Alinea los hijos en el centro del eje principal (vertical).
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Título del contenido.
              const Text(
                'FIREBASE',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
              // Espacio vertical entre los textos.
              const SizedBox(height: 15),
              // Definición de Firebase.
              const Text(
                'Firebase es una plataforma en la nube de Google para el desarrollo de aplicaciones web y móviles. [1, 2, 3] Proporciona un conjunto de herramientas y servicios que aceleran el desarrollo, como bases de datos en tiempo real, autenticación de usuarios, hosting, almacenamiento en la nube y mucho más, permitiendo a los desarrolladores centrarse en la experiencia del usuario. [1, 7]',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.justify,
              ),
              // Espacio vertical antes del botón.
              const SizedBox(height: 25),
              // Botón personalizado para regresar.
              ElevatedButton(
                // La función onPressed se ejecuta al presionar el botón.
                onPressed: () {
                  // Navigator.pop elimina la ruta actual (esta pantalla) de la pila
                  // de navegación y vuelve a la pantalla anterior.
                  Navigator.pop(context);
                },
                // El hijo del botón es una fila (Row) para poner texto e ícono juntos.
                child: const Row(
                  // Centra el contenido de la fila.
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Regresar a la página anterior',
                      style: TextStyle(fontSize: 16),
                    ),
                    // Espacio horizontal entre el texto y el ícono.
                    SizedBox(width: 10),
                    Icon(Icons.arrow_back_ios),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}