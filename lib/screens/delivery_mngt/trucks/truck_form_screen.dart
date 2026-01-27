import 'package:flutter/material.dart';
import '../../../widgets/main_scaffold.dart';
import '../../../widgets/section_card.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/custom_dropdown_field.dart';
import 'package:aicweb/utils/screen_extension.dart';
import 'truck_list_screen.dart';
import 'package:awesome_dialog/awesome_dialog.dart';

class TruckFormScreen extends StatefulWidget {
  const TruckFormScreen({super.key});

  @override
  _TruckFormScreenState createState() => _TruckFormScreenState();
}

class _TruckFormScreenState extends State<TruckFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _codigoController = TextEditingController();
  final TextEditingController _marcaController = TextEditingController();
  final TextEditingController _modeloController = TextEditingController();
  final TextEditingController _placaController = TextEditingController();
  final TextEditingController _colorController = TextEditingController();
  final TextEditingController _razonSocialController = TextEditingController();
  final TextEditingController _identificacionController =
      TextEditingController();

  String? _sucursal;
  String? _tipoCamion;
  String? _tipoIdentificacion;
  String _estado = 'Activo';

  /*@override
  Widget build(BuildContext context) {
    return MainScaffold(
      title: 'Control de Reparto',
      username: 'mmartinez@unidas.com.ec',
      body: LayoutBuilder(
        builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            //constraints: const BoxConstraints(maxWidth: 1000),
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  _buildHeader(),
                  const SizedBox(height: 2),
                  Expanded(
                    child: Form(
                      key: _formKey,
                      child: ListView(
                        //padding: const EdgeInsets.all(16),
                        children: [
                          _buildTopRow(),
                          const SizedBox(height: 8),
                          CustomDropdownField(
                            label: 'Sucursal',
                            value: _sucursal,
                            options: [
                              'MATRIZ',
                              'QUITO',
                              'AMBATO',
                              'MANTA',
                              'MACHALA',
                            ],
                            onChanged: (val) => setState(() => _sucursal = val),
                          ),
                          SectionCard(
                            icon: Icons.local_shipping,
                            title: 'Datos del Camión',
                            headerColor: Colors.blueAccent.shade100,
                            child: Column(
                              children: [
                                CustomTextField(
                                  label: 'Marca',
                                  controller: _marcaController,
                                  formato: 'letras',
                                  icon: Icons.directions_car,
                                ),
                                CustomTextField(
                                  label: 'Modelo',
                                  controller: _modeloController,
                                  formato: 'letras',
                                  icon: Icons.build,
                                ),
                                CustomTextField(
                                  label: 'Placa',
                                  controller: _placaController,
                                  formato: 'placa',
                                  maxLength: 8,
                                  icon: Icons.confirmation_number,
                                ),
                                CustomTextField(
                                  label: 'Color',
                                  controller: _colorController,
                                  formato: 'letras',
                                  icon: Icons.palette,
                                ),
                                CustomDropdownField(
                                  label: 'Tipo',
                                  value: _tipoCamion,
                                  options: [
                                    'ALQUILER',
                                    'FABRICA',
                                    'COOP. TRANSPORTE',
                                    'VENDEDOR',
                                    'CLIENTE',
                                  ],
                                  onChanged:
                                      (val) => setState(() => _tipoCamion = val),
                                ),
                              ],
                            ),
                          ),
                          SectionCard(
                            icon: Icons.account_circle_outlined,
                            title: 'Información del Transportista',
                            headerColor: Colors.grey.shade300,
                            child: Column(
                              children: [
                                CustomTextField(
                                  label: 'Razón Social',
                                  controller: _razonSocialController,
                                  formato: 'letras',
                                  maxLength: 50,
                                  icon: Icons.business,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: CustomDropdownField(
                                        label: 'Tipo Ident.',
                                        value: _tipoIdentificacion,
                                        options: ['01', '04', '05', '06'],
                                        onChanged:
                                            (val) => setState(
                                              () => _tipoIdentificacion = val,
                                            ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      flex: 2,
                                      child: CustomTextField(
                                        label: 'Identificación',
                                        controller: _identificacionController,
                                        formato: 'numerosletras',
                                        maxLength: 20,
                                        icon: Icons.perm_identity,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
        },
      ),
    );
  }*/
  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      title: 'Control de Reparto',
      username: 'mmartinez@unidas.com.ec',
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildHeader(),
              const SizedBox(height: 8),
              _buildTopRow(),
              const SizedBox(height: 8),
              CustomDropdownField(
                label: 'Sucursal',
                value: _sucursal,
                options: [
                  'MATRIZ',
                  'QUITO',
                  'AMBATO',
                  'MANTA',
                  'MACHALA',
                ],
                onChanged: (val) => setState(() => _sucursal = val),
              ),
              SectionCard(
                icon: Icons.local_shipping,
                title: 'Datos del Camión',
                headerColor: Colors.blueAccent.shade100,
                child: Column(
                  children: [
                    CustomTextField(
                      label: 'Marca',
                      controller: _marcaController,
                      formato: 'letras',
                      icon: Icons.directions_car,
                    ),
                    CustomTextField(
                      label: 'Modelo',
                      controller: _modeloController,
                      formato: 'letras',
                      icon: Icons.build,
                    ),
                    CustomTextField(
                      label: 'Placa',
                      controller: _placaController,
                      formato: 'placa',
                      maxLength: 8,
                      icon: Icons.confirmation_number,
                    ),
                    CustomTextField(
                      label: 'Color',
                      controller: _colorController,
                      formato: 'letras',
                      icon: Icons.palette,
                    ),
                    CustomDropdownField(
                      label: 'Tipo',
                      value: _tipoCamion,
                      options: [
                        'ALQUILER',
                        'FABRICA',
                        'COOP. TRANSPORTE',
                        'VENDEDOR',
                        'CLIENTE',
                      ],
                      onChanged: (val) => setState(() => _tipoCamion = val),
                    ),
                  ],
                ),
              ),
              SectionCard(
                icon: Icons.account_circle_outlined,
                title: 'Información del Transportista',
                headerColor: Colors.grey.shade300,
                child: Column(
                  children: [
                    CustomTextField(
                      label: 'Razón Social',
                      controller: _razonSocialController,
                      formato: 'letras',
                      maxLength: 50,
                      icon: Icons.business,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 1,
                          child: CustomDropdownField(
                            label: 'Tipo Ident.',
                            value: _tipoIdentificacion,
                            options: ['01', '04', '05', '06'],
                            onChanged: (val) =>
                                setState(() => _tipoIdentificacion = val),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          flex: 2,
                          child: CustomTextField(
                            label: 'Identificación',
                            controller: _identificacionController,
                            formato: 'numerosletras',
                            maxLength: 20,
                            icon: Icons.perm_identity,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return LayoutBuilder(
      builder: (context, constraints) {
        //bool isSmall = constraints.maxWidth < 600;
        return Container(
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
                'Gestion de Camiones',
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
        spacing:
            4, // Puedes ajustar este valor, por ejemplo a 2 o dejarlo en 0 si lo quieres pegado
        runSpacing: 4,
        children: [
          _buildCompactIconButton(Icons.add, Colors.indigo, 'Nuevo', _nuevo),
          _buildCompactIconButton(Icons.save, Colors.green, 'Guardar', _grabar),
          _buildCompactIconButton(
            Icons.delete_forever,
            Colors.redAccent,
            'Eliminar',
            _eliminar,
          ),
          _buildCompactIconButton(
            Icons.cancel_outlined,
            Colors.orange,
            'Cancelar',
            _cancelar,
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
            icon: const Icon(Icons.save),
            label: const Text('Guardar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
            onPressed: _grabar,
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.delete_forever),
            label: const Text('Eliminar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
            ),
            onPressed: _eliminar,
          ),
          ElevatedButton.icon(
            icon: const Icon(Icons.cancel_outlined),
            label: const Text('Cancelar'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
            ),
            onPressed: _cancelar,
          ),
        ],
      );
    }
  }

  Widget _buildTopRow() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: CustomTextField(
            label: 'Código',
            controller: _codigoController,
            enabled: false,
            obligatorio: false,
            icon: Icons.qr_code,
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          flex: 1,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text(
                'Activo',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Switch(
                  key: ValueKey(_estado),
                  value: _estado == 'Activo',
                  onChanged:
                      (val) =>
                          setState(() => _estado = val ? 'Activo' : 'Inactivo'),
                ),
              ),
            ],
          ),
        ),
      ],
    );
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
          padding: const EdgeInsets.all(
            4,
          ), // Muy pequeño, apenas un poco de área táctil
          child: Icon(
            icon,
            color: color,
            size: 20,
          ), // Icono más pequeño si quieres
        ),
      ),
    );
  }

  void _nuevo() {
    setState(() {
      _codigoController.clear();
      _marcaController.clear();
      _modeloController.clear();
      _placaController.clear();
      _colorController.clear();
      _razonSocialController.clear();
      _identificacionController.clear();
      _sucursal = null;
      _tipoCamion = null;
      _tipoIdentificacion = null;
      _estado = 'Activo';
    });
  }

  void _grabar() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Datos guardados correctamente'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Por favor revisa los errores en el formulario'),
          backgroundColor: Colors.redAccent,
        ),
      );
    }
  }

  void _eliminar() {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.warning,
      animType: AnimType.scale,
      title: '¿Estás seguro?',
      desc: '¿Deseas eliminar este registro?',
      width: 400,
      btnCancelText: 'Cancelar',
      btnCancelOnPress: () {
        // Cierra automáticamente
      },
      btnCancelColor:
          Colors
              .blueGrey, 
      btnOkText: 'Eliminar',
      btnOkOnPress: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Registro eliminado'),
            backgroundColor: Colors.orange,
          ),
        );
      },
      btnOkColor:
          Colors
              .red, // (opcional) para hacer el botón de eliminar más llamativo
    ).show();
  }

  void _cancelar() {
    AwesomeDialog(
      context: context,
      dialogType: DialogType.question,
      animType: AnimType.scale,
      title: '¿Estás seguro?',
      desc: '¿Deseas cancelar y regresar a la pantalla de consulta?',
      width: 400,
      btnCancelText: 'No',
      btnCancelOnPress: () {
        // Se cierra automáticamente al pulsar "No"
      },
      btnOkText: 'Sí',
      btnOkOnPress: () {
        _nuevo();
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const TruckListScreen()),
        );
      },
      btnOkColor: Colors.green, // Opcional para dar color al botón "Sí"
    ).show();
  }
}
