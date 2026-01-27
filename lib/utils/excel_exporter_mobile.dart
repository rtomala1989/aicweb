import 'dart:io';
import 'dart:typed_data';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

Future<void> exportarExcel(
  BuildContext context,
  List<Map<String, dynamic>> data,
  List<String> headers, {
  String fileName = 'reporte.xlsx',
}) async {
  final excel = Excel.createExcel();

  // ✅ Renombramos la hoja inicial para evitar Sheet1 vacía
  final sheet = excel['Sheet1']; // .rename('Sheet1', 'Hoja1');

  // ✅ Añadimos los encabezados
  sheet.appendRow(headers.map((h) => TextCellValue(h)).toList());

  // ✅ Añadimos los datos
  for (final row in data) {
    sheet.appendRow(
      headers.map((h) => TextCellValue(row[h]?.toString() ?? '')).toList(),
    );
  }

  // ✅ Convertir a bytes
  final bytes = Uint8List.fromList(excel.encode()!);

  // ✅ Nombre por defecto con timestamp
  final timestamp = DateTime.now()
      .toIso8601String()
      .replaceAll(RegExp(r'[-:T.]'), '')
      .substring(0, 14);
  String finalFileName = fileName;
  if (!finalFileName.toLowerCase().endsWith('.xlsx')) {
    finalFileName += '.xlsx';
  }
  finalFileName = finalFileName.replaceAll('.xlsx', '_$timestamp.xlsx');

  Directory? saveDir;

  if (Platform.isAndroid) {
    // ✅ Guardar en Downloads para Android
    saveDir = Directory('/storage/emulated/0/Download');
  } else if (Platform.isIOS) {
    // ✅ Guardar en Documents para iOS
    saveDir = await getApplicationDocumentsDirectory();
  }

  if (saveDir == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('No se pudo determinar la carpeta de guardado.')),
    );
    return;
  }

  final filePath = '${saveDir.path}/$finalFileName';
  final file = File(filePath);
  await file.writeAsBytes(bytes);

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text('Archivo guardado: $finalFileName')),
  );

  // ✅ Abrir automáticamente el archivo
  await OpenFilex.open(filePath);
}