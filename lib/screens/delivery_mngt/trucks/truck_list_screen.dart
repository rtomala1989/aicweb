import '/models/branch_model.dart';
import '/services/branch_services.dart';
import 'package:flutter/material.dart';
import 'truck_form_screen.dart';
import 'package:aicweb/widgets/main_scaffold.dart';
import 'package:aicweb/widgets/pagination_controls.dart';
import 'responsive_card_list_truck.dart';
import 'package:aicweb/utils/excel_exporter.dart';
import 'package:aicweb/utils/screen_extension.dart';
import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class TruckListScreen extends StatefulWidget {
  const TruckListScreen({super.key});

  @override
  State<TruckListScreen> createState() => _TruckListScreenState();
}

class _TruckListScreenState extends State<TruckListScreen> {
  Set<String> expandedCardIds = {}; // O String? si solo permitís uno
  //String? selectedSucursal = 'MATRIZ';
  List<BranchModel> sucursales = [];
  BranchModel? selectedSucursal;
  final TextEditingController _searchController = TextEditingController();

  String? selectedEstado = 'ACTIVO';
  String searchText = '';
  int registrosPorPagina = 10;
  int currentPage = 1;

  void _toggleCardExpansion(String id) {
    setState(() {
      if (expandedCardIds.contains(id)) {
        expandedCardIds.remove(id);
      } else {
        expandedCardIds.add(id);
      }
    });
  }

  void _resetCardExpansion() {
    setState(() {
      expandedCardIds.clear();
    });
  }

  late List<Map<String, dynamic>> trucks;
  List<Map<String, String>> sucursalesArr = [
    {'code': 'MA', 'desc': 'MATRIZ'},
    {'code': 'SQ', 'desc': 'QUITO'},
    {'code': 'SA', 'desc': 'AMBATO'},
    {'code': 'SM', 'desc': 'MANTA'},
    {'code': 'MC', 'desc': 'MACHALA'},
  ];

  /*List<Map<String, dynamic>> trucks = List.generate(185, (index) {
    final codigo = (index + 1).toString();
    final sucursal =
        ['MATRIZ', 'QUITO', 'AMBATO', 'MANTA', 'MACHALA'][index % 5];
    final marca = ['CHEVROLET', 'KIA', 'TOYOTA', 'FORD', 'NISSAN'][index % 5];
    final modelo =
        ['SAIL', 'RIO', 'COROLLA', 'FIESTA', 'SENTRA', 'F-150'][index % 6];
    final placa =
        'G${String.fromCharCode(65 + (index % 26))}${String.fromCharCode(65 + ((index + 5) % 26))}-${1000 + index}';
    final color =
        ['VINO', 'NEGRO', 'BLANCO', 'GRIS', 'ROJO', 'AZUL', 'CAFE'][index % 7];
    final tipo =
        [
          'CLIENTE',
          'VENDEDOR',
          'ALQUILER',
          'FABRICA',
          'COOP. TRANSPORTE',
        ][index % 5];
    final estado = ['ACTIVO', 'INACTIVO'][index % 2];

    return {
      'CODIGO': codigo,
      'SUCURSAL': sucursal,
      'MARCA': marca,
      'MODELO': modelo,
      'PLACA': placa,
      'COLOR': color,
      'TIPO': tipo,
      'ESTADO': estado,
    };
  });*/

  List<String> columnas = [
    'CODIGO',
    'SUCURSAL',
    'MARCA',
    'MODELO',
    'PLACA',
    'COLOR',
    'TIPO',
    'ESTADO',
    'OPCIONES',
  ];

  @override
  void initState() {
    super.initState();
    cargarSucursales();

    trucks = List.generate(185, (index) {
      final codigo = (index + 1).toString();
      final sucursalData = sucursalesArr[index % sucursalesArr.length];

      return {
        'CODIGO': codigo,
        'SUCURSAL': sucursalData['desc'], // para mostrar en la tabla
        'SUCURSAL_COD': sucursalData['code'], // para filtrar
        'MARCA': ['CHEVROLET', 'KIA', 'TOYOTA', 'FORD', 'NISSAN'][index % 5],
        'MODELO':
            ['SAIL', 'RIO', 'COROLLA', 'FIESTA', 'SENTRA', 'F-150'][index % 6],
        'PLACA':
            'G${String.fromCharCode(65 + (index % 26))}'
            '${String.fromCharCode(65 + ((index + 5) % 26))}-${1000 + index}',
        'COLOR':
            ['VINO', 'NEGRO', 'BLANCO', 'GRIS', 'ROJO', 'AZUL', 'CAFE'][index %
                7],
        'TIPO':
            [
              'CLIENTE',
              'VENDEDOR',
              'ALQUILER',
              'FABRICA',
              'COOP. TRANSPORTE',
            ][index % 5],
        'ESTADO': ['ACTIVO', 'INACTIVO'][index % 2],
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    //final isSmallScreen = MediaQuery.of(context).size.width < 640;

    final filteredTrucks =
        trucks.where((t) {
          final matchesSearch = t.values.any(
            (v) =>
                v.toString().toLowerCase().contains(searchText.toLowerCase()),
          );

          final matchesSucursal =
              selectedSucursal?.branch == '*' ||
              t['SUCURSAL_COD'] == selectedSucursal?.branch;
          final matchesEstado =
              selectedEstado == null || t['ESTADO'] == selectedEstado;

          return matchesSearch && matchesSucursal && matchesEstado;
        }).toList();

    final totalPages = (filteredTrucks.length / registrosPorPagina).ceil();
    final displayedTrucks =
        filteredTrucks
            .skip((currentPage - 1) * registrosPorPagina)
            .take(registrosPorPagina)
            .toList();

    return MainScaffold(
      title: 'Control de Reparto',
      username: 'mmartinez@unidas.com.ec',
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start, // Alinea al top
                  children: [
                    _buildFilters(), // Carga los filtros
                    const SizedBox(height: 8),
                    _buildHeader(),
                    const SizedBox(height: 8),
                    _buildSearchPage(),

                    context.isSmallScreen
                        ? ResponsiveCardListTruck(
                          data: displayedTrucks,
                          expandedCardIds: expandedCardIds,
                          onToggleExpand: _toggleCardExpansion,
                        )
                        : _buildTable(displayedTrucks),

                    PaginationControls(
                      currentPage: currentPage,
                      totalPages: totalPages,
                      itemsPerPage: registrosPorPagina,
                      totalItems: filteredTrucks.length,
                      onPrevious: () {
                        if (currentPage > 1) {
                          setState(() {
                            currentPage--;
                            _resetCardExpansion(); // 🔒 Cierra los cards
                          });
                        }
                      },
                      onNext: () {
                        if (currentPage < totalPages) {
                          setState(() {
                            currentPage++;
                            _resetCardExpansion(); // 🔒 Cierra los cards
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildFilters() {
    return Card(
      margin: const EdgeInsets.fromLTRB(0, 1, 1, 0),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: ExpansionTile(
        leading: const Icon(Icons.search, color: Colors.lightBlue),
        iconColor: Colors.lightBlue,
        collapsedIconColor: Colors.lightBlue,
        backgroundColor: Colors.grey[100],
        //tilePadding: const EdgeInsets.fromLTRB(10,0,10,0),
        tilePadding: const EdgeInsets.symmetric(horizontal: 10),
        // Reducimos la densidad visual
        visualDensity: const VisualDensity(vertical: -4),
        collapsedBackgroundColor: Colors.white,
        title: const Text(
          'Filtros',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.blue),
        ),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Línea 1
                Row(
                  children: [
                    const Text(
                      'Sucursal:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      //width: 250,
                      child: 
                        /*DropdownButton<BranchModel>(
                        value: selectedSucursal,
                        onChanged: (BranchModel? nueva) {
                          if (nueva == null) return;

                          setState(() {
                            selectedSucursal = nueva;
                            currentPage = 1;
                            expandedCardIds.clear(); // 🔥 Cierra los cards
                          });
                        },
                        items:
                            sucursales.map((branch) {
                              return DropdownMenuItem<BranchModel>(
                                value: branch,
                                child: Text(branch.description),
                              );
                            }).toList(),
                      ),*/
                      DropdownButton2<BranchModel>(
                        isExpanded: true,
                        hint: Text('Selecciona una sucursal'),
                        value: selectedSucursal,
                        items: sucursales.map((branch) {
                          return DropdownMenuItem<BranchModel>(
                            value: branch,
                            child: Text(branch.description),
                          );
                        }).toList(),
                        onChanged: (BranchModel? nueva) {
                          if (nueva == null) return;
                          setState(() {
                            selectedSucursal = nueva;
                            currentPage = 1;
                            expandedCardIds.clear();
                          });
                        },
                        dropdownSearchData: DropdownSearchData(
                          searchController: _searchController,
                          searchInnerWidgetHeight: 60,
                          searchInnerWidget: Padding(
                            padding: const EdgeInsets.all(8),
                            child: TextField(
                              controller: _searchController,
                              decoration: 
                                /*InputDecoration(
                                hintText: 'Buscar sucursal...',
                                border: OutlineInputBorder(),
                              ),*/
                              InputDecoration(
                                labelText: 'Buscar sucursal...',
                                isDense: true,
                                filled: true,
                                fillColor: Colors.white,
                                suffixIcon: const Icon(Icons.search),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(color: Colors.blue),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(8),
                                  borderSide: const BorderSide(
                                    color: Colors.blue,
                                    width: 2,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          searchMatchFn: (item, searchValue) {
                            return (item.value?.description.toLowerCase() ?? '')
                                .contains(searchValue.toLowerCase());
                          },
                        ),
                        buttonStyleData: const ButtonStyleData(
                          padding: EdgeInsets.symmetric(horizontal: 16),
                          height: 50,
                        ),
                        dropdownStyleData: const DropdownStyleData(
                          maxHeight: 300,
                        ),
                      ),


                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Línea 2
                Row(
                  children: [
                    const Text(
                      'Estado:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 22),
                    Expanded(
                      //width: 250,
                      child: 
                        /*DropdownButton<String>(
                        value: selectedEstado,
                        onChanged: (val) {
                          setState(() {
                            selectedEstado = val;
                            currentPage = 1;
                            expandedCardIds.clear();
                          });
                        },
                        items:
                            ['ACTIVO', 'INACTIVO']
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ),
                                )
                                .toList(),
                      ),*/
                      DropdownButton2<String>(
                        isExpanded: true,
                        value: selectedEstado,
                        items: ['ACTIVO', 'INACTIVO']
                            .map(
                              (e) => DropdownMenuItem<String>(
                                value: e,
                                child: Text(e),
                              ),
                            )
                            .toList(),
                        onChanged: (String? val) {
                          if (val == null) return;
                          setState(() {
                            selectedEstado = val;
                            currentPage = 1;
                            expandedCardIds.clear();
                          });
                        },
                        hint: Text('Selecciona estado'),
                        buttonStyleData: const ButtonStyleData(
                          height: 50,
                          padding: EdgeInsets.symmetric(horizontal: 16),
                        ),
                        dropdownStyleData: const DropdownStyleData(
                          maxHeight: 200,
                        ),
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
  }

  Widget _customPopupItemBuilder(BuildContext context, BranchModel item, bool isSelected) {
    return ListTile(
      selected: isSelected,
      title: Text(item.description),
    );
  }

  Widget _buildSearchPage() {
    return LayoutBuilder(
      builder: (context, constraints) {
        //bool isMobile = constraints.maxWidth < 600;

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(8),
              topRight: Radius.circular(8),
            ),
          ),
          child:
              context.isSmallScreen
                  ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Campo de búsqueda
                      TextField(
                        onChanged: (val) {
                          setState(() {
                            searchText = val;
                            currentPage = 1;
                            expandedCardIds.clear();
                          });
                        },
                        decoration: InputDecoration(
                          labelText: 'Buscar',
                          isDense: true,
                          filled: true,
                          fillColor: Colors.white,
                          suffixIcon: const Icon(Icons.search),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(color: Colors.blue),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide: const BorderSide(
                              color: Colors.blue,
                              width: 2,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Text(
                            'Reg. por página:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 8),
                          _buildDropdown(),
                        ],
                      ),
                    ],
                  )
                  : Row(
                    children: [
                      // Campo de búsqueda ajustado
                      Flexible(
                        flex: 3,
                        child: TextField(
                          onChanged: (val) {
                            setState(() {
                              searchText = val;
                              currentPage = 1;
                              expandedCardIds.clear();
                            });
                          },
                          decoration: InputDecoration(
                            labelText: 'Buscar',
                            isDense: true,
                            filled: true,
                            fillColor: Colors.white,
                            suffixIcon: const Icon(
                              Icons.search,
                              color: Colors.blue,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(color: Colors.blue),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: const BorderSide(
                                color: Colors.blue,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const Spacer(),
                      const Text(
                        'Reg. por página:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(width: 8),
                      _buildDropdown(),
                    ],
                  ),
        );
      },
    );
  }

  Widget _buildDropdown() {
    return DropdownButton2<int>(
      value: registrosPorPagina,
      onChanged: (val) => setState(() => registrosPorPagina = val!),
      items:
          [10, 20, 50, 80, 100]
              .map(
                (e) => DropdownMenuItem<int>(
                  value: e,
                  child: Text(
                    '$e',
                    style: const TextStyle(decoration: TextDecoration.none),
                  ),
                ),
              )
              .toList(),
      underline: const SizedBox.shrink(),
      dropdownStyleData: DropdownStyleData(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      buttonStyleData: ButtonStyleData(
        height: 44,
        width: 80,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.blue),
        ),
      ),
      iconStyleData: IconStyleData(
        icon: const Icon(Icons.arrow_drop_down, color: Colors.blue),
        iconSize: 28,
        openMenuIcon: const Icon(Icons.arrow_drop_up, color: Colors.blue),
      ),
    );
  }

  Widget _buildHeader() {
    return LayoutBuilder(
      builder: (context, constraints) {
        //bool isSmall = constraints.maxWidth < 600;
        return Container(
          height: 60,
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.grey.shade300, // fondo gris fijo
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              const Icon(Icons.local_shipping, color: Colors.black87, size: 28),
              const SizedBox(width: 12),
              const Text(
                'Listado de Camiones',
                style: TextStyle(
                  color: Colors.black87,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              _buildActionButtons(context.isSmallScreen),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActionButtons(bool isSmall) {
    if (isSmall) {
      return Wrap(
        spacing: 4,
        runSpacing: 4,
        children: [
          _buildCompactIconButton(Icons.add, Colors.indigo, 'Nuevo', _nuevo),
          _buildCompactIconButton(
            Icons.print,
            Colors.blue,
            'Imprimir',
            _imprimir,
          ),
          _buildCompactIconButton(
            Icons.table_view,
            Colors.green,
            'Exportar',
            _exportar,
          ),
        ],
      );
    } else {
      return ButtonBar(
        alignment: MainAxisAlignment.end,
        buttonPadding: const EdgeInsets.symmetric(horizontal: 4),
        children: [
          ElevatedButton.icon(
            icon: const Icon(Icons.add),
            label: const Text('Nuevo'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
            ),
            onPressed: _nuevo,
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.print),
            label: const Text('Imprimir'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            onPressed: _imprimir,
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.table_view),
            label: const Text('Exportar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            onPressed: _exportar,
          ),
        ],
      );
    }
  }

  Widget _buildCompactIconButton(
    IconData icon,
    Color color,
    String tooltip,
    VoidCallback onPressed,
  ) {
    return GestureDetector(
      onTap: onPressed,
      child: Tooltip(
        message: tooltip,
        child: Container(
          padding: const EdgeInsets.all(4),
          child: Icon(icon, color: color, size: 20),
        ),
      ),
    );
  }

  Widget _buildTable(List<Map<String, dynamic>> data) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: constraints.maxWidth),
            child: DataTable(
              headingRowColor: MaterialStateProperty.all(Colors.blue.shade100),
              columns:
                  columnas
                      .map(
                        (col) => DataColumn(
                          label: Text(
                            col,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      )
                      .toList(),
              rows:
                  data.map((truck) {
                    return DataRow(
                      cells:
                          columnas.map((col) {
                            if (col == 'OPCIONES') {
                              final estado = truck['ESTADO'];

                              return DataCell(
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: Icon(
                                        Icons.edit,
                                        color:
                                            estado == 'ACTIVO'
                                                ? Colors.orange
                                                : Colors.grey,
                                      ),
                                      tooltip: 'Modificar',
                                      onPressed:
                                          estado == 'ACTIVO'
                                              ? () =>
                                                  _modificar(truck['CODIGO'])
                                              : null,
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.delete,
                                        color:
                                            estado == 'ACTIVO'
                                                ? Colors.redAccent
                                                : Colors.grey,
                                      ),
                                      tooltip: 'Eliminar',
                                      onPressed:
                                          estado == 'ACTIVO'
                                              ? () => _eliminar(truck['CODIGO'])
                                              : null,
                                    ),
                                  ],
                                ),
                              );
                            }
                            return DataCell(Text(truck[col].toString()));
                          }).toList(),
                    );
                  }).toList(),
            ),
          ),
        );
      },
    );
  }

  void cargarSucursales() async {
    final data = await BranchServices.cargarSucursales();
    setState(() {
      sucursales = data;
      selectedSucursal = sucursales.firstWhere(
        (s) => s.branch == '*',
        orElse: () => sucursales.first,
      );
    });
  }

  void _nuevo() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TruckFormScreen()),
    );
  }

  void _imprimir() {}

  void _exportar() async {
    // Excluimos la columna 'OPCIONES' del Excel
    final columnasAExportar =
        columnas.where((col) => col != 'OPCIONES').toList();

    // Tomamos todos los registros filtrados, no solo los de la página actual
    final filteredTrucks =
        trucks.where((t) {
          final matchesSearch = t.values.any(
            (v) =>
                v.toString().toLowerCase().contains(searchText.toLowerCase()),
          );

          final matchesSucursal =
              selectedSucursal?.branch == '*' ||
              t['SUCURSAL'] == selectedSucursal?.branch;

          final matchesEstado =
              selectedEstado == null || t['ESTADO'] == selectedEstado;

          return matchesSearch && matchesSucursal && matchesEstado;
        }).toList();

    await exportarExcel(
      context,
      filteredTrucks,
      columnasAExportar,
      fileName: 'reporte_camiones',
    );
  }

  void _modificar(String codigoCamion) {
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

  void _eliminar(String codigoCamion) {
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