import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../utils/validators.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool enabled;
  final String formato; // letras, numeros, numerosletras, mail, telefono, celular, placa, todo
  final int? maxLength;
  final bool obligatorio;
  final IconData? icon;

  const CustomTextField({
    super.key,
    required this.label,
    required this.controller,
    this.enabled = true,
    this.formato = 'todo',
    this.maxLength,
    this.obligatorio = true,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: TextFormField(
        controller: controller,
        enabled: enabled,
        inputFormatters: [UpperCaseTextFormatter()],
        textCapitalization: TextCapitalization.characters,
        maxLength: maxLength,
        validator: (value) {
          if (!obligatorio && (value == null || value.trim().isEmpty)) {
            return null;
          }

          switch (formato) {
            case 'letras':
              return Validators.validateRegex(value, label, Validators.letras, 'Solo se permiten letras');
            case 'numeros':
              return Validators.validateRegex(value, label, Validators.numeros, 'Solo se permiten números');
            case 'numerosletras':
              return Validators.validateRegex(value, label, Validators.numerosLetras, 'Solo se permiten letras y números');
            case 'mail':
              return Validators.validateRegex(value, label, Validators.mail, 'Correo electrónico inválido');
            case 'telefono':
              return Validators.validateRegex(value, label, Validators.telefono, 'Teléfono inválido');
            case 'celular':
              return Validators.validateRegex(value, label, Validators.celular, 'Celular inválido');
            case 'placa':
              return Validators.validateRegex(value, label, Validators.placa, 'Formato de placa inválido. Ej: ABC-1234');
            default:
              return Validators.validateObligatorio(value, label);
          }
        },
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon != null ? Icon(icon) : null,
          filled: true,
          fillColor: Colors.grey.shade50,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}
