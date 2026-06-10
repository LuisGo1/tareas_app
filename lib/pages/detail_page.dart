import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String task;

  const DetailPage({
    super.key,
    required this.task,
  });

  @override
  Widget build(BuildContext context) {
    double anchoPantalla =
        MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalle'),
      ),
      body: Center(
        child: Container(
          width: anchoPantalla * 0.8,
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.task_alt,
                size: 80,
              ),
              const SizedBox(height: 20),
              Text(
                task,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: anchoPantalla * 0.05,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}