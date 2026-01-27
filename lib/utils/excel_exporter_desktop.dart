import 'dart:io';
import 'dart:typed_data';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:file_selector/file_selector.dart';

Future<void> exportarExcel(
  BuildContext context,
  List<Map<String, dynamic>> data,
  List<String> headers, {
  String fileName = 'reporte.xlsx',
}) async {
  final excel = Excel.createExcel();

  // Renombra la hoja inicial y NO crea una nueva
  final sheet = excel['Sheet1']; //.rename('Sheet1', 'Hoja1');

  sheet.appendRow(headers.map((h) => TextCellValue(h)).toList());

  for (final row in data) {
    sheet.appendRow(
      headers.map((h) => TextCellValue(row[h]?.toString() ?? '')).toList(),
    );
  }

  final bytes = Uint8List.fromList(excel.encode()!);

  // Asegura extensión y agrega timestamp
  final timestamp = DateTime.now().toIso8601String().replaceAll(RegExp(r'[-:T.]'), '').substring(0, 14);
  String finalFileName = fileName;
  if (!finalFileName.toLowerCase().endsWith('.xlsx')) {
    finalFileName += '.xlsx';
  }
  finalFileName = finalFileName.replaceAll('.xlsx', '_$timestamp.xlsx');

  final path = await getSavePath(suggestedName: finalFileName);
  if (path != null) {
    final file = File(path);
    await file.writeAsBytes(bytes);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Archivo guardado en $path')),
    );
  } else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('No se seleccionó ubicación para guardar el archivo.')),
    );
  }
}