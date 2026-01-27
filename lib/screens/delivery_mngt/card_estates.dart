import 'package:flutter/material.dart';

class EstadoCards extends StatelessWidget {
  const EstadoCards({super.key});

  @override
  Widget build(BuildContext context) {
    final estados = [
      {
        'color': Colors.blue,
        'titulo': 'Pedidos de hoy',
        'cantidad': 12,
        'icono': Icons.local_shipping,
      },
      {
        'color': Colors.green,
        'titulo': 'Entregados',
        'cantidad': 40,
        'icono': Icons.done,
      },
      {
        'color': Colors.orange,
        'titulo': 'Pendientes',
        'cantidad': 40,
        'icono': Icons.pending_actions,
      },
      {
        'color': Colors.red,
        'titulo': 'Atrasados',
        'cantidad': 5,
        'icono': Icons.warning,
      },
    ];

    return Center(
      child: Wrap(
        spacing: 14,
        runSpacing: 14,
        alignment: WrapAlignment.center,
        runAlignment: WrapAlignment.center,
        children: estados.map((e) {
          return Card(
            color: e['color'] as Color,
            child: SizedBox(
              width: 150,
              height: 150,
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(
                      backgroundColor:
                          (e['color'] as Color).withAlpha((0.1 * 255).toInt()),
                      foregroundColor: Colors.white,
                      child: Icon(e['icono'] as IconData, size: 34),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      e['cantidad'].toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      e['titulo'].toString(),
                      style: const TextStyle(color: Colors.white),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}