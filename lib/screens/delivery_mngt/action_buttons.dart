import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  const ActionButtons({super.key});

  @override
  Widget build(BuildContext context) {
    final acciones = [
      {'icon': Icons.inventory, 'label': 'Registrar entrega'},
      {'icon': Icons.list_alt, 'label': 'Ver pedidos asignados'},
      {'icon': Icons.location_on, 'label': 'Ubicación en tiempo real'},
      {'icon': Icons.upload_file, 'label': 'Cargar comprobantes'},
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: acciones.map((a) {
        return ElevatedButton.icon(
          onPressed: () {},
          icon: Icon(a['icon'] as IconData),
          label: Text(a['label'] as String),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black87,
            elevation: 2,
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          ),
        );
      }).toList(),
    );
  }
}