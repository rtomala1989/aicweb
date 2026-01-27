class Validators {
  static final RegExp letras = RegExp(r'^[A-ZÁÉÍÓÚÑ ]+$');
  static final RegExp numeros = RegExp(r'^[0-9]+$');
  static final RegExp numerosLetras = RegExp(r'^[A-Z0-9]+$');
  static final RegExp mail = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  static final RegExp telefono = RegExp(r'^\d{7,10}$');
  static final RegExp celular = RegExp(r'^\d{10}$');
  static final RegExp placa = RegExp(r'^[A-Z]{3}-\d{4}$');

  static String? validateObligatorio(String? value, String label) {
    if (value == null || value.trim().isEmpty) {
      return 'El campo "$label" es obligatorio';
    }
    return null;
  }

  static String? validateRegex(String? value, String label, RegExp pattern, String mensajeError) {
    if (value == null || value.trim().isEmpty) {
      return 'El campo "$label" es obligatorio';
    }
    if (!pattern.hasMatch(value.toUpperCase())) {
      return mensajeError;
    }
    return null;
  }

  static String? validateMaxLength(String? value, String label, int maxLength) {
    if (value != null && value.length > maxLength) {
      return 'El campo "$label" no puede superar $maxLength caracteres';
    }
    return null;
  }

static String formatearFechaHora(DateTime? fecha) {
    if (fecha != null) {
      final diasSemana = [
        'lunes', 'martes', 'miércoles', 'jueves', 'viernes', 'sábado', 'domingo'
      ];

      final meses = [
        'enero', 'febrero', 'marzo', 'abril', 'mayo', 'junio',
        'julio', 'agosto', 'septiembre', 'octubre', 'noviembre', 'diciembre'
      ];

      final diaSemana = diasSemana[fecha.weekday - 1];
      final dia = fecha.day;
      final mes = meses[fecha.month - 1];
      final anio = fecha.year;

      final hora = fecha.hour % 12 == 0 ? 12 : fecha.hour % 12;
      final minuto = fecha.minute.toString().padLeft(2, '0');
      final periodo = fecha.hour >= 12 ? 'p.m.' : 'a.m.';

      return '$diaSemana, $dia de $mes de $anio, $hora:$minuto $periodo';
    }
    return '';
  }
}
