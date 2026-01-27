/*import 'package:flutter/material.dart';

class TableProcess extends StatelessWidget {
  const TableProcess({super.key});

  @override
  Widget build(BuildContext context) {
    final data = [
      {'Proceso': 'Documentos recibidos', 'Total': 185, 'En progreso': 185, 'Completados': 80},
      {'Proceso': 'Documentos separados', 'Total': 142, 'En progreso': 60, 'Completados': 82},
      {'Proceso': 'Guías creadas', 'Total': 65, 'En progreso': 40, 'Completados': 25},
      {'Proceso': 'Rutas en tránsito', 'Total': 18, 'En progreso': 12, 'Completados': 6},
    ];

    final scrollController = ScrollController();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Estado del proceso del día',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Scrollbar(
          thumbVisibility: true,
          controller: scrollController,
          child: SingleChildScrollView(  
            controller: scrollController,
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: const BoxConstraints(minWidth: 630),
              child: Table(
                columnWidths: const {
                  0: FlexColumnWidth(3),  // Proceso
                  1: FixedColumnWidth(100), // Total
                  2: FixedColumnWidth(100), // En prog
                  3: FixedColumnWidth(100), // Comple
                },
                border: TableBorder.symmetric(
                  inside: BorderSide(width: 0.5, color: Colors.grey.shade300),
                  outside: BorderSide(width: 1, color: Colors.grey.shade400),
                ),
                children: [
                  // Encabezado
                  TableRow(
                    decoration: BoxDecoration(color: Colors.blue.shade700),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text('Proceso', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text('Total', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text('En progreso', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text('Completado', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),

                  // Datos
                  ...[
                    {'Proceso': 'Documentos recibidos', 'Total': 185, 'En progreso': 185, 'Completados': 80},
                    {'Proceso': 'Documentos separados', 'Total': 142, 'En progreso': 60, 'Completados': 82},
                    {'Proceso': 'Guías creadas', 'Total': 65, 'En progreso': 40, 'Completados': 25},
                    {'Proceso': 'Rutas en tránsito', 'Total': 18, 'En progreso': 12, 'Completados': 6},
                  ].map((row) => TableRow(
                    children: [
                      Padding(padding: const EdgeInsets.all(6), child: Text(row['Proceso'].toString())),
                      Center(child: Text(row['Total'].toString())),
                      Center(child: Text(row['En progreso'].toString())),
                      Center(child: Text(row['Completados'].toString())),
                    ],
                  )),
                ],
              )

            ),
          ),
        ),
      ],
    );
  }
}*/

import 'package:flutter/material.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
import 'package:aicweb/utils/screen_extension.dart';

class TableProcess extends StatelessWidget {
  const TableProcess({super.key});

  @override
  Widget build(BuildContext context) {
    final data = [
      {'Proceso': 'Documentos recibidos', 'Icono': Icons.markunread_mailbox, 'Total': 185, 'En progreso': 185, 'Completados': 80},
      {'Proceso': 'Documentos separados', 'Icono': MdiIcons.fileMultipleOutline, 'Total': 142, 'En progreso': 60, 'Completados': 82},
      {'Proceso': 'Guías creadas', 'Icono': Icons.local_shipping, 'Total': 65, 'En progreso': 40, 'Completados': 25},
      {'Proceso': 'Rutas en tránsito', 'Icono': Icons.directions_bus, 'Total': 18, 'En progreso': 12, 'Completados': 6},
    ];

    //final isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Estado del proceso del día',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Table(
          columnWidths: {
            0: FlexColumnWidth(context.isSmallScreen ? 2 : 3),
            1: FlexColumnWidth(2),
            2: FlexColumnWidth(2),
            3: FlexColumnWidth(2),
          },
          border: TableBorder.symmetric(
            inside: BorderSide(width: 0.5, color: Colors.grey),
            outside: BorderSide(width: 1, color: Colors.grey.shade400),
          ),
          children: [// Encabezado
            TableRow(
              decoration: BoxDecoration(color: Colors.blue.shade700),
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    'Proceso',
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Center(
                    child: Text('Total', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Center(
                    child: Text('En progreso', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Center(
                    child: Text('Completados', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),

            // Filas
            ...data.map((row) => TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: context.isSmallScreen
                      ? Icon(row['Icono'] as IconData, color: Colors.blue.shade800)
                      : Text(row['Proceso'].toString(), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.blue)),                        
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Center(child: Text(row['Total'].toString())),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Center(child: Text(row['En progreso'].toString())),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Center(child: Text(row['Completados'].toString())),
                ),
              ],
            )),
          ],
        ),
        if (context.isSmallScreen) buildIconLegend(),
      ],
    );
  }

  /*
  Widget buildIconLegend() {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Leyenda de iconos:',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        ),
        SizedBox(height: 4),
        Table(
          columnWidths: const {
            0: FixedColumnWidth(30),
            1: FlexColumnWidth(),
          },
          border: TableBorder(
            horizontalInside: BorderSide.none,
            verticalInside: BorderSide.none,
            top: BorderSide.none,
            bottom: BorderSide.none,
            left: BorderSide.none,
            right: BorderSide.none,
          ),
          children: [
            _buildLegendRow(Icons.markunread_mailbox, 'Documentos Recibidos'),
            _buildLegendRow(MdiIcons.fileMultipleOutline, 'Documentos separados'),            
            _buildLegendRow(Icons.local_shipping, 'Guías Creadas'),
            _buildLegendRow(Icons.directions_bus, 'Rutas en Transito'),
          ],
        ),
      ],
    ),
  );
}*/

Widget buildIconLegend() {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Leyenda de iconos:',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        ),
        SizedBox(height: 4),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Table(
                columnWidths: const {
                  0: FixedColumnWidth(30),
                  1: FlexColumnWidth(),
                },
                //border: TableBorder.none,
                children: [
                  _buildLegendRow(Icons.markunread_mailbox, 'Documentos Recibidos'),
                  _buildLegendRow(MdiIcons.fileMultipleOutline, 'Documentos separados'),
                ],
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Table(
                columnWidths: const {
                  0: FixedColumnWidth(30),
                  1: FlexColumnWidth(),
                },
                //border: TableBorder.none,
                children: [
                  _buildLegendRow(Icons.local_shipping, 'Guías Creadas'),
                  _buildLegendRow(Icons.directions_bus, 'Rutas en Tránsito'),
                ],
              ),
            ),
          ],
        ),
      ],
    ),
  );
}


TableRow _buildLegendRow(IconData icon, String label) {
  return TableRow(
    children: [
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Icon(icon, size: 16, color: Colors.grey[700]),
      ),
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Text(
          label,
          style: TextStyle(fontSize: 10, color: Colors.grey[800]),
        ),
      ),
    ],
  );
}

}
