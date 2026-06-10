import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const List<String> tareas = [
    'Estudiar Flutter',
    'Hacer ejercicio',
    'Comprar comida',
    'Leer documentación',
    'Aprender GoRouter',
    'Aprender a ',
  ];

  @override
  Widget build(BuildContext context) {
    double anchoPantalla =
        MediaQuery.of(context).size.width;

    bool esTablet = anchoPantalla > 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis Tareas '),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: tareas.length,
          itemBuilder: (context, index) {
            return Card(
              child: ListTile(
                title: Text(
                  tareas[index],
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: const Icon(
                  Icons.arrow_forward_ios,
                ),
                onTap: () {
                  context.push(
                    '/detail/${tareas[index]}',
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}