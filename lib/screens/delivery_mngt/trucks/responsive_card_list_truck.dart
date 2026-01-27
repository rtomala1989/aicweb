import 'package:flutter/material.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:aicweb/utils/screen_extension.dart';

class ResponsiveCardListTruck extends StatelessWidget {
  final List<Map<String, dynamic>> data;
  final Set<String> expandedCardIds;
  final Function(String) onToggleExpand;

  const ResponsiveCardListTruck({super.key, 
          required this.data,   
          required this.expandedCardIds,
          required this.onToggleExpand,});

  @override
  Widget build(BuildContext context) {
    //bool isSmallScreen = MediaQuery.of(context).size.width < 600;

    if (!context.isSmallScreen) return const SizedBox(); // Solo para pantallas pequeñas

    return ListView.builder(
      shrinkWrap: true,
      physics: const BouncingScrollPhysics(),
      itemCount: data.length,
      itemBuilder: (context, index) {
        final item = data[index];
        final id = item['CODIGO']; // Campo identificador único
        final isExpanded = expandedCardIds.contains(id);
        
        final headerText =
            "${item['MARCA'] ?? ''} ${item['MODELO'] ?? ''} ${item['PLACA'] ?? ''}";
        final estado = item['ESTADO'];

        return Card(
          margin: const EdgeInsets.fromLTRB(0, 1, 1, 0), // margen izquierdo
          elevation: 3,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          child: ExpansionTile(
            //leading: const Icon(Icons.directions_car, color: Colors.lightBlue),
            key: ValueKey(id),//PageStorageKey(id), // evita que Flutter recuerde mal el estado
            initiallyExpanded: isExpanded,
            onExpansionChanged: (bool expanded) => onToggleExpand(id),

            iconColor: Colors.lightBlue,
            collapsedIconColor: Colors.lightBlue,
            visualDensity: const VisualDensity(horizontal: 0, vertical: -4),
            tilePadding: const EdgeInsets.fromLTRB(10,0,10,0),
            collapsedBackgroundColor: Colors.white,
            collapsedTextColor: Colors.lightBlue,
            textColor: Colors.black,
            backgroundColor: Colors.grey[100],
            title: Row(
              children: [
                Expanded(
                  child: Text(
                    headerText,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.lightBlue,
                    ),
                  ),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(Icons.edit, color: estado == 'ACTIVO' ? Colors.orange : Colors.grey),
                  onPressed: estado == 'ACTIVO' ? () => _modificar(item['CODIGO'], context) : null,
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  icon: Icon(Icons.delete, color: estado == 'ACTIVO' ? Colors.redAccent : Colors.grey),
                  onPressed: estado == 'ACTIVO' ? () => _eliminar(item['CODIGO'], context) : null,
                ),
              ],
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _buildRow("Sucursal", item["SUCURSAL"], icon: Icons.business),
                        ),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: _buildRow("Código", item["CODIGO"], icon: Icons.qr_code),
                          ),
                        ),
                      ],
                    ),
                    _buildRow("Marca", item["MARCA"], icon: Icons.car_repair),

                    Row(
                      children: [
                        Expanded(
                          child: _buildRow("Modelo", item["MODELO"], icon: Icons.precision_manufacturing),
                        ),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: _buildRow("Placa", item["PLACA"], icon: Icons.directions_car_filled),
                          ),
                        ),
                      ],
                    ),

                    Row(
                      children: [
                        Expanded(
                          child: _buildRow("Color", item["COLOR"], icon: Icons.palette),
                        ),
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: _buildRow("Tipo", item["TIPO"], icon: Icons.car_crash),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRow(String label, dynamic value, {IconData? icon}) {
    TextStyle defaultStyle = const TextStyle(color: Colors.black87);
    TextStyle boldStyle = const TextStyle(fontWeight: FontWeight.bold);

    Widget valueWidget;

    switch (label.toUpperCase()) {
      case "TIPO":
        valueWidget = Text(
          value?.toString() ?? '-',
          style: boldStyle.copyWith(color: Colors.blue),
        );
        break;
      case "PLACA":
        valueWidget = Container(
          //padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          width: double.infinity, // para que use todo el ancho disponible
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.deepPurple,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            value?.toString().toUpperCase() ?? '-',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        );
        break;
      case "CÓDIGO":
      case "CODIGO":
        valueWidget = Text(
          value?.toString() ?? '-',
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.deepOrange,
          ),
        );
        break;
      default:
        valueWidget = Text(value?.toString() ?? '-', style: defaultStyle);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) Icon(icon, size: 16, color: Colors.blueAccent),
          const SizedBox(width: 6),
          Text("$label: ", style: boldStyle),
          const SizedBox(width: 4),
          Expanded(child: valueWidget),
        ],
      ),
    );
  }

void _modificar(String codigoCamion, BuildContext context) {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.info,
      animType: AnimType.scale,
      title: 'Modificar',
      desc: 'Modificando camión con código $codigoCamion',
      width: 400,
      btnOkText: 'Cerrar',
      btnOkOnPress: () {
        // Aquí llamas al formulario o lógica con el código
        debugPrint('Modificar camión $codigoCamion');
      },
    ).show();
  }

  void _eliminar(String codigoCamion, BuildContext context) {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.warning,
      animType: AnimType.scale,
      title: '¿Estás seguro?',
      desc: '¿Deseas eliminar el camión con código $codigoCamion?',
      width: 400,
      btnCancelText: 'Cancelar',
      btnCancelColor: Colors.grey,
      btnCancelOnPress: () {},
      btnOkText: 'Eliminar',
      btnOkColor: Colors.red,
      btnOkOnPress: () {
        // Aquí pones la lógica con el código
        debugPrint('Eliminar camión $codigoCamion');

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Camión $codigoCamion eliminado'),
            backgroundColor: Colors.orange,
          ),
        );
      },
    ).show();
  }
}
