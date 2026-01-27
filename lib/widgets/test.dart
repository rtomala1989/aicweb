/*
@override
  Widget build(BuildContext context) {
    final bool isLargeScreen = MediaQuery.of(context).size.width >= 1000;
    final GlobalKey iconKey = GlobalKey();

    return Scaffold(
      appBar: AppBar(
        title: Center(child: widget.title),//Text(widget.title),
        actions: [
          if (isLargeScreen)
            IconButton(
              icon: Icon(isDrawerFixed ? Icons.lock_open : Icons.lock),
              onPressed: () => setState(() => isDrawerFixed = !isDrawerFixed),
            ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: GestureDetector(
              key: iconKey,
              onTap: () {
                if (_overlayEntry == null) {
                  _showUserPanel(context, iconKey);
                } else {
                  _hideUserPanel();
                }
              },
              child: const CircleAvatar(
                backgroundImage: AssetImage('assets/images/user_avatar.png'),
              ),
            ),
          ),
        ],
      ),

      drawer: isLargeScreen && isDrawerFixed
          ? null
          : Drawer(
              child: MenuWidget(
                onItemSelected: (route) {
                  Navigator.pop(context); // cierra el drawer en móvil
                  Navigator.pushNamed(context, route);
                },
              ),
            ),
      body: Row(
        children: [
          if (isLargeScreen && isDrawerFixed)
            SizedBox(
              width: 260,
              child: Drawer(
                elevation: 0,
                child: MenuWidget(
                  onItemSelected: (route) {
                    Navigator.pushNamed(context, route);
                  },
                ),
              ),
            ),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: widget.body,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
*/
/*
import 'package:flutter/material.dart';
import '../screens/menu/menu_items.dart';

class MenuWidget extends StatefulWidget {
  final Function(String route) onItemSelected;
  final bool _menuExpanded = true;

  const MenuWidget({super.key, required this.onItemSelected});

  @override
  State<MenuWidget> createState() => _MenuWidgetState();
}

class _MenuWidgetState extends State<MenuWidget> {
  final Map<String, bool> _expanded = {};
  String _selectedRoute = '';

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: _buildMenuItems(appMenuItems),
            ),
          ),
          const Divider(height: 1, color: Colors.black26),
          _buildUserSection(),
        ],
      ),
    );
  }

  // ✅ Ícono alineado a la izquierda, sin separadores
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.only(left: 16, top: 10, bottom: 10),
      child: Row(
        children: [
          Image.asset(
            'assets/images/aicweb_logo2.png',
            height: 40,
          ),
        ],
      ),
    );
  }

  List<Widget> _buildMenuItems(List<MenuItem> items, {int level = 0}) {
    return items.map((item) {
      final expanded = _expanded[item.title] ?? false;

      final bool isNivel1 = item.children?.any((c) => c.children != null && c.children!.isNotEmpty) ?? false;
      final bool isNivel2 = !isNivel1 && item.children != null;

      // Nivel 1: encabezado con contenedor, hijos por fuera
      if (isNivel1) {
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey.shade100,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.15),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ],
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                leading: item.icon != null ? Icon(item.icon, color: Colors.blue) : null,
                title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                trailing: Icon(expanded ? Icons.expand_less : Icons.expand_more),
                onTap: () {
                  setState(() => _expanded[item.title] = !expanded);
                },
              ),
            ),
            if (expanded) ..._buildMenuItems(item.children!, level: 1),
          ],
        );
      }

      // Nivel 2: encabezado con borde, hijos normales
      else if (isNivel2) {
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.only(left: 16, right: 12, top: 6),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(6),
                color: Colors.grey.shade50,
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                leading: item.icon != null ? Icon(item.icon, color: Colors.blueGrey) : null,
                title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                trailing: Icon(expanded ? Icons.expand_less : Icons.expand_more),
                onTap: () {
                  setState(() => _expanded[item.title] = !expanded);
                },
              ),
            ),
            if (expanded) ..._buildMenuItems(item.children!, level: 2),
          ],
        );
      }

      // Nivel 3: hoja final con línea árbol
      final isSelected = item.route == _selectedRoute;
      return Container(
        margin: const EdgeInsets.only(left: 24),
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              color: Colors.grey.shade400,
              width: 1.5,
            ),
          ),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.only(left: 28, right: 16),
          leading: item.icon != null
              ? Icon(item.icon, color: isSelected ? Colors.blue : Colors.black87, size: 20)
              : null,
          title: Text(
            item.title,
            style: TextStyle(
              color: isSelected ? Colors.blue : null,
              fontWeight: isSelected ? FontWeight.bold : null,
              fontSize: 14,
            ),
          ),
          selected: isSelected,
          selectedTileColor: Colors.blue.withOpacity(0.1),
          onTap: () {
            Navigator.pop(context);
            if (item.route != null) {
              setState(() => _selectedRoute = item.route!);
              widget.onItemSelected(item.route!);
            }
          },
        ),
      );
    }).toList();
  }

  Widget _buildUserSection() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 18,
            backgroundImage: AssetImage('assets/images/user_avatar.png'),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Marco Xavier\nAdministrador',
              style: const TextStyle(fontSize: 13),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.red),
            onPressed: () {
              // Acción para cerrar sesión
            },
          ),
        ],
      ),
    );
  }
}
*/
/*
import 'package:aicdroid/config/app_preference.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:intl/intl.dart'; // Para manejar fechas y horas
import 'dart:ui'; // Para efecto blur

class HomeView extends StatelessWidget {
const HomeView({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
body: Stack(
fit: StackFit.expand,
children: [
// 📌 Imagen de fondo con más transparencia
SizedBox(height: 1000),
Positioned.fill(
top: 200,
child: Opacity(
opacity: 0.6, // 🔵 Ajuste de opacidad para mejorar visibilidad
child: Image.asset(
'assets/images/fondo_home.png',
fit: BoxFit.cover,
),
),
),
// 📌 Capa semitransparente para mejorar contraste
Positioned.fill(
child: Container(
color: Colors.black
.withAlpha((0.1 * 255).toInt()), // 🎨 Overlay sutil
),
),

// 📌 Contenido principal
SingleChildScrollView(
padding: EdgeInsets.all(16),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
_buildWelcomeBanner(),
SizedBox(height: 20),
_buildQuickStats(),
],
),
),
],
),
);
}

/// 📌 Banner de bienvenida con transparencia, degradado y color dinámico
Widget _buildWelcomeBanner() {
String userName = AppPreferences().userName ?? "Usuario";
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
child: Icon(greetingData.icon, size: 50, color: Colors.white),
)
.fade(duration: 600.ms) // 🔥 Aparece con fade
.scale(duration: 600.ms) // 🔥 Zoom-in sutil
.then(delay: 300.ms) // 🔄 Pequeña pausa
.shake(
hz: 3,
curve: Curves.easeInOut), // 🔄 Pequeño temblor sutil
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
fontWeight: FontWeight.bold),
textAlign: TextAlign.center,
),
),
Animate(
child: Text("👋",
style: TextStyle(
fontSize: 28)), // 🔥 Agregamos la mano animada
)
.fade(duration: 600.ms)
.slideX(
begin: -0.2,
end: 0.2,
duration: 600.ms,
curve: Curves.easeInOut)
.then(delay: 300.ms) // 🔄 Pequeña pausa entre movimientos
.slideX(
begin: 0.2,
end: -0.2,
duration: 600.ms,
curve: Curves.easeInOut)
.then(delay: 300.ms) // 🔄 Otra pausa
.slideX(
begin: -0.2,
end: 0.2,
duration: 600.ms,
curve: Curves
.easeInOut), // 🔄 Repite el movimiento 3 veces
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
Colors.yellowAccent.withAlpha((0.75 * 255).toInt())
];
} else if (hour >= 12 && hour < 18) {
return [
Colors.blueAccent.withAlpha((0.75 * 255).toInt()),
Colors.lightBlueAccent.withAlpha((0.75 * 255).toInt())
];
} else {
return [
Colors.indigo.shade900.withAlpha((0.4 * 255).toInt()),
Colors.deepPurple.shade700.withAlpha((0.75 * 255).toInt())
];
}
}

/// 📌 Función para obtener el saludo según la hora del día
GreetingData _getGreetingData() {
final hour = DateTime.now().hour;
if (hour >= 5 && hour < 12) {
return GreetingData(
message: "¡Buenos días! ☀️",
icon: Icons.wb_sunny,
);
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

/// 📌 Resumen de actividad o métricas clave con mejor integración visual
Widget _buildQuickStats() {
return Row(
mainAxisAlignment: MainAxisAlignment.spaceEvenly,
children: [
// _buildStatCard("Ventas Hoy", "\$5,230", Icons.attach_money),
//_buildStatCard("Solicitudes", "3 pendientes", Icons.assignment),
//_buildStatCard("Inventario", "12,500 uds", Icons.store),
],
);
}

Widget _buildStatCard(String title, String value, IconData icon) {
return Container(
padding: EdgeInsets.all(20),
width: 100,
decoration: BoxDecoration(
color: Colors.white.withAlpha((1.90 * 255).toInt()),
borderRadius: BorderRadius.circular(10),
boxShadow: [
BoxShadow(
color:
Colors.black.withAlpha((0.1 * 255).toInt()), // ✨ Sombra sutil
blurRadius: 5,
offset: Offset(0, 3),
),
],
border: Border.all(
color: Colors.white.withAlpha((0.2 * 255).toInt()), // 🟠 Borde sutil
width: 1,
),
),
child: Column(
children: [
Icon(icon, color: Colors.blue, size: 30),
SizedBox(height: 5),
Text(value,
style: TextStyle(
fontSize: 14,
fontWeight: FontWeight.bold,
color: Colors.blue)),
SizedBox(height: 2),
Text(title, style: TextStyle(fontSize: 12, color: Colors.black)),
],
),
);
}
}

class GreetingData {
final String message;
final IconData icon;

GreetingData({required this.message, required this.icon});
}
*/