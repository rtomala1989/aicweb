import 'package:flutter/material.dart';
import 'package:aicweb/screens/menu/menu_widget.dart';
//import 'triangle_painter.dart';
import 'package:aicweb/utils/truck_animation.dart';

class MainScaffold extends StatefulWidget {
  final String title;
  final String username;
  final Widget body;

  const MainScaffold({
    super.key,
    required this.title,
    required this.username,
    required this.body,
  });

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold>
    with WidgetsBindingObserver {
  bool isDrawerFixed = false;
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    if (_overlayEntry != null) _hideUserPanel();
  }

  void _hideUserPanel() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  /*void _showUserPanel(BuildContext context, GlobalKey iconKey) {
    final renderBox = iconKey.currentContext!.findRenderObject() as RenderBox;
    final size = renderBox.size;
    final offset = renderBox.localToGlobal(Offset.zero);
    final screenWidth = MediaQuery.of(context).size.width;

    double left = offset.dx;
    const panelWidth = 250.0;

    if (left + panelWidth > screenWidth) {
      left = screenWidth - panelWidth - 6;
      if (left < 6) left = 6;
    }

    _overlayEntry = OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _hideUserPanel,
        child: Stack(
          children: [
            Positioned(
              left: offset.dx + size.width / 2 - 3, //8
              top: offset.dy + size.height - 2,
              child: CustomPaint(
                size: const Size(16, 8),
                painter: TrianglePainter(color: Colors.red),
              ),
            ),
            Positioned(
              left: left,
              top: offset.dy + size.height + 6,
              child: Material(
                elevation: 8,
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: panelWidth,
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Usuario: ${widget.username}', style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        )),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.lock_reset, color: Colors.blue),
                        title: const Text('Cambiar contraseña', style: TextStyle(
                                          color: Colors.green,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        )),
                        onTap: _hideUserPanel,
                      ),
                      ListTile(
                        leading: const Icon(Icons.logout, color: Colors.red),
                        title: const Text('Cerrar sesión', style: TextStyle(
                                          color: Colors.blue,
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                        )),
                        onTap: _hideUserPanel,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
  }*/

  @override
  Widget build(BuildContext context) {
    final bool isLargeScreen = MediaQuery.of(context).size.width >= 1000;
    final GlobalKey iconKey = GlobalKey();

    return Scaffold( 
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: Stack(
          children: [
            // Fondo del AppBar (color claro)
            Container(
              color: Color(0xFFFAF5EE),//Colors.blue[50],
              height: 50 + MediaQuery.of(context).padding.top,
            ),

            // Fondo azul redondeado solo detrás del título
            Align(
              alignment: Alignment.topCenter,
              child: Container(
                margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 8),
                decoration: const BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20),
                    bottomRight: Radius.circular(20),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      'Control de Reparto',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 12),
                    TruckAnimation(),
                  ],
                ),

              ),
            ),

            // Elementos laterales (menú, bloqueo, avatar)
            isDrawerFixed
            ? const SizedBox.shrink() // No se muestra nada si el drawer es fijo
            : Positioned(
              left: 0,
              top: MediaQuery.of(context).padding.top,
              child: Builder(
                builder: (context) => GestureDetector(
                  onTap: () {
                    Scaffold.of(context).openDrawer(); // Abre el menú lateral
                  },                  
                  child: ClipPath(
                    clipper: InwardRightCurveClipper(),
                    child: CustomPaint(
                      size: Size(30, 50),
                      painter: PatternPainter(),
                      child: Container(
                        width: 30,
                        height: 50,
                        color: Colors.grey.shade300.withOpacity(0.8),
                        child: Center(
                          child: Icon(Icons.chevron_right, size: 24, color: Colors.black),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Positioned(
              right: 8, //48
              top: MediaQuery.of(context).padding.top,
              child: IconButton(
                icon: Icon(isDrawerFixed ? Icons.lock_open : Icons.lock),
                onPressed: () => setState(() => isDrawerFixed = !isDrawerFixed),
              ),
            ),            
          ],
        ),
      ),
      drawer: isLargeScreen && isDrawerFixed
          ? null
          : MenuWidget(
                onItemSelected: (route) {
                  Navigator.pop(context); // cierra el drawer en móvil
                  Navigator.pushNamed(context, route);
                },
              ),
      body: Row(
        children: [
          if (isLargeScreen && isDrawerFixed)
                MenuWidget(
                  onItemSelected: (route) {
                    Navigator.pushNamed(context, route);
                  },
                ),
          Expanded(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 2000),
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
}

class InwardRightCurveClipper extends CustomClipper<Path> {
  @override 
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(0, 0); // Esquina superior izquierda
    path.lineTo(size.width, 0); // Lado superior recto hacia la derecha
    path.lineTo(size.width, size.height - 20); // Baja recto por el borde derecho
    path.quadraticBezierTo(
      size.width, size.height, // Punto de control para curva hacia adentro
      size.width - 25, size.height, // Termina hacia la izquierda (hacia adentro)
    );
    path.lineTo(0, size.height); // Línea inferior hacia la izquierda
    path.close(); // Cierra el path

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class PatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade400
      ..strokeWidth = 2;

    const spacing = 6.0;

    for (double x = -size.height; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x + size.height, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}