// Importa el paquete de Material Design.
import 'package:flutter/material.dart';
// Importa el archivo de la segunda página.
// Asegúrate de que la ruta sea correcta según la estructura de tu proyecto.
import 'package:counter/pages/pagina02.dart';

// Función principal de la aplicación.
void main() {
  runApp(const MyApp());
}

// Widget raíz de la aplicación.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // La propiedad 'home' define el widget que se mostrará como pantalla de inicio.
      home: const MyHomePage(title: 'Página 01: Navegando :D'),
    );
  }
}

// MyHomePage es un StatefulWidget porque su estado puede cambiar.
// Aunque en este ejemplo no cambia, es la estructura estándar.
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// Clase de estado para MyHomePage.
class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Muestra el título pasado desde el widget MyHomePage.
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Home'),
            // Botón que activará la navegación.
            ElevatedButton(
              child: const Text('Ir a la página 02'),
              // La función onPressed se ejecuta cuando se presiona el botón.
              onPressed: () {
                // Navigator.push se utiliza para navegar a una nueva pantalla.
                // 'context' es el BuildContext actual.
                // MaterialPageRoute crea una ruta de estilo Material Design.
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Pagina02()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}