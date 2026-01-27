import 'package:flutter/material.dart';
import '../../widgets/main_scaffold.dart';
import 'delivery_mngt/table_process.dart';
import 'delivery_mngt/card_estates.dart';
import 'delivery_mngt/bar_chart_packages_truck.dart';
import 'delivery_mngt/entregas_criticas_table.dart';
import 'delivery_mngt/action_buttons.dart';
import 'package:aicweb/utils/screen_extension.dart';
import 'package:intl/intl.dart'; // Para manejar fechas y horas
import 'dart:ui'; // Para efecto blur
import 'package:flutter_animate/flutter_animate.dart';

class DashboardReparto extends StatelessWidget {
  const DashboardReparto({super.key});

  @override
  Widget build(BuildContext context) {
    return MainScaffold(
      title: 'Control de Reparto',
      username: 'mmartinez@unidas.com.ec',
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return  SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildWelcomeBanner(),
                    const SizedBox(height: 24),
                    LayoutBuilder(
                      builder: (context, constraints) {
              
                        return context.isSmallScreen
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const TableProcess(),
                                  const SizedBox(height: 16),
                                  const EstadoCards(),
                                  const SizedBox(height: 16),
              
                                  const BarChartPackagesTruck(),
                                  const SizedBox(height: 16),
                                  const EntregasCriticasTable(),
                                ],
                              )
                            : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(child: TableProcess()),
                                      const SizedBox(width: 16),
                                      Expanded(child: EstadoCards()),
                                    ],
                                  ),
                                Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(child: BarChartPackagesTruck()),
                                      const SizedBox(width: 16),
                                      Expanded(child: EntregasCriticasTable()),
                                    ],
                                  ),
                              ],
                            );
                      },
                    ),
                    const SizedBox(height: 24),
                    const ActionButtons(),
                  ],
                ),
              );
          },
        ),
      ),
    );
  }

  /// 📌 Banner de bienvenida con transparencia, degradado y color dinámico
  Widget _buildWelcomeBanner() {
    String userName =
        "Marco Martínez"; //AppPreferences().userName ?? "Usuario";
    GreetingData greetingData = _getGreetingData();

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: _getBannerColors(), // 📌 Cambia los colores según la hora
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Animate(
                    child: Icon(
                      greetingData.icon,
                      size: 50,
                      color: Colors.white,
                    ),
                  )
                  .fade(duration: 600.ms) // 🔥 Aparece con fade
                  .scale(duration: 600.ms) // 🔥 Zoom-in sutil
                  .then(delay: 300.ms) // 🔄 Pequeña pausa
                  .shake(
                    hz: 3,
                    curve: Curves.easeInOut,
                  ), // 🔄 Pequeño temblor sutil
              SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      "${greetingData.message}, $userName ",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 5),
              Text(
                "Hoy es ${DateFormat('EEEE, d MMMM', 'es').format(DateTime.now())}",
                style: TextStyle(color: Colors.white),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 📌 Función para definir los colores del banner según la hora del día
  List<Color> _getBannerColors() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return [
        Colors.orangeAccent.withAlpha((0.75 * 255).toInt()),
        Colors.yellowAccent.withAlpha((0.75 * 255).toInt()),
      ];
    } else if (hour >= 12 && hour < 18) {
      return [
        Colors.blueAccent.withAlpha((0.75 * 255).toInt()),
        Colors.lightBlueAccent.withAlpha((0.75 * 255).toInt()),
      ];
    } else {
      return [
        Colors.indigo.shade900.withAlpha((0.4 * 255).toInt()),
        Colors.deepPurple.shade700.withAlpha((0.75 * 255).toInt()),
      ];
    }
  }

  /// 📌 Función para obtener el saludo según la hora del día
  GreetingData _getGreetingData() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 12) {
      return GreetingData(message: "¡Buenos días! ☀️", icon: Icons.wb_sunny);
    } else if (hour >= 12 && hour < 18) {
      return GreetingData(
        message: "¡Buenas tardes! 🌤️",
        icon: Icons.wb_cloudy,
      );
    } else {
      return GreetingData(
        message: "¡Buenas noches! 🌙",
        icon: Icons.nights_stay,
      );
    }
  }
}

class GreetingData {
  final String message;
  final IconData icon;

  GreetingData({required this.message, required this.icon});
}