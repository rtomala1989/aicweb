import 'package:flutter/material.dart';

class EntregasCriticasTable extends StatelessWidget {
  const EntregasCriticasTable({super.key});

  @override
  Widget build(BuildContext context) {
    final ScrollController verticalController = ScrollController();

    final entregas = [
      {'doc': 'DMA0001258', 'destino': 'Cliente', 'estado': 'Pendiente'},
      {'doc': 'DMA0001361', 'destino': 'Machala', 'estado': 'Atrasada'},
      {'doc': 'DMA0001870', 'destino': 'Garzota', 'estado': 'Pendiente'},
      {'doc': 'DMA0001310', 'destino': 'Alborada', 'estado': 'Pendiente'},
      {'doc': 'DMA0001529', 'destino': 'Urdesa', 'estado': 'Pendiente'},
      {'doc': 'DMA0001530', 'destino': 'Centro', 'estado': 'Pendiente'},
      {'doc': 'DMA0001531', 'destino': 'Sur', 'estado': 'Atrasada'},
      {'doc': 'DMA0001532', 'destino': 'Norte', 'estado': 'Pendiente'},
      {'doc': 'DMA0001533', 'destino': 'Samanes', 'estado': 'Pendiente'},
      {'doc': 'DMA0001534', 'destino': 'La Aurora', 'estado': 'Pendiente'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 8),
          child: Text(
            'Entregas Críticas',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Column(
            children: [
              // Cabecera fija
              Container(
                color: Colors.blue.shade700,
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                child: Row(
                  children: const [
                    Expanded(flex: 3, child: Text('Documento', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                    Expanded(flex: 3, child: Text('Destino', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                    Expanded(flex: 2, child: Text('Estado', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                  ],
                ),
              ),
              // Datos con scroll
              SizedBox(
                height: 250,
                child: Scrollbar(
                  thumbVisibility: true,
                  controller: verticalController,
                  child: ListView.builder(
                    controller: verticalController,
                    itemCount: entregas.length,
                    itemBuilder: (context, index) {
                      final e = entregas[index];
                      final color = e['estado'] == 'Atrasada' ? Colors.red : Colors.black;

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                        child: Row(
                          children: [
                            Expanded(flex: 3, child: Text(e['doc']!)),
                            Expanded(flex: 3, child: Text(e['destino']!)),
                            //Expanded(flex: 2, child: Text(e['estado']!, style: TextStyle(color: color))),
                            Expanded(
                              flex: 2,
                              child: Row(
                                children: [
                                  if (e['estado'] == 'Atrasada')
                                    const Icon(Icons.warning, color: Colors.red, size: 16),
                                  if (e['estado'] == 'Atrasada')
                                    const SizedBox(width: 4),
                                  Text(
                                    e['estado']!,
                                    style: TextStyle(
                                      color: e['estado'] == 'Atrasada' ? Colors.red : Colors.blue,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}