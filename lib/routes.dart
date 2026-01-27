import 'package:flutter/material.dart';
import 'screens/dashboard_reparto.dart';
import 'screens/delivery_mngt/trucks/truck_list_screen.dart';
// importa aquí tus otras pantallas

final Map<String, WidgetBuilder> appRoutes = {
  '/': (context) => const DashboardReparto(),
  '/camiones': (context) => const TruckListScreen(),
  '/tripulantes': (context) => Placeholder(), // reemplaza con pantalla real
  '/asignaciones': (context) => Placeholder(),
  '/guia-reparto': (context) => Placeholder(),
  '/exclusion-documentos': (context) => Placeholder(),
  '/reporte-guia': (context) => Placeholder(),
  '/reporte-1': (context) => Placeholder(),
  '/reporte-2': (context) => Placeholder(),
  '/medidas': (context) => Placeholder(),
};
