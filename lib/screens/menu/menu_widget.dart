import 'package:flutter/material.dart';
import 'menu_items.dart';

class MenuWidget extends StatefulWidget {
  final Function(String route) onItemSelected;

  const MenuWidget({super.key, required this.onItemSelected});

  @override
  State<MenuWidget> createState() => _MenuWidgetState();
}

class _MenuWidgetState extends State<MenuWidget> {
  final Map<String, bool> _expanded = {};
  String _selectedRoute = '';
  bool _menuExpanded = true;
  final GlobalKey _userTileKey = GlobalKey();

  void _toggleExpansion(String tappedId, List<MenuItem> allItems) {
    // Encuentra todos los IDs que deben permanecer abiertos
    Set<String> idsToKeepOpen = _collectAncestorIds(tappedId, allItems);

    setState(() {
      // Cierra todos los niveles excepto los necesarios
      _expanded.updateAll((key, value) => idsToKeepOpen.contains(key) ? _expanded[key]! : false);

      // Alterna el estado del que se tocó
      _expanded[tappedId] = !(_expanded[tappedId] ?? false);
    });
  }

  Set<String> _collectAncestorIds(String id, List<MenuItem> items, [String? parentId]) {
    Set<String> result = {};

    void traverse(List<MenuItem> currentItems, [List<String> path = const []]) {
      for (var item in currentItems) {
        final newPath = [...path, item.id];
        if (item.id == id) {
          result.addAll(path);
          break;
        }
        if (item.children != null && item.children!.isNotEmpty) {
          traverse(item.children!, newPath);
        }
      }
    }

    traverse(items);
    return result;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: _menuExpanded ? 260 : 70,
      decoration: BoxDecoration(
        color: Color(0xFFFAF5EE), //Claro //
                //Color(0xFF222B38), //Color del fondo Oscuro
        /*image: DecorationImage(
          image: AssetImage('assets/images/circuito.png'),
          fit: BoxFit.cover, // Puedes usar cover, contain, fill, etc.
          opacity: 0.1, // opcional, para hacerlo transparente sutil
        ),*/
        border: Border(
          right: BorderSide(color: Colors.grey.shade300),
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(1, 0))
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: _buildMenuItems(appMenuItems),
              ),
            ),
            const Divider(height: 1),
            _buildUserItem(), // 👈 Esto queda siempre al fondo, fuera del scroll
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return SizedBox(
      height: 100, // altura fija para todo el Row
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Transform.translate(
            offset: Offset(15, 50),
            child: Image.asset('assets/images/logo_aict.png', height: 45),
          ),
          if (_menuExpanded) const Spacer(),
          Align(
            alignment: Alignment.topRight,
            child: GestureDetector(
              onTap: () {
                setState(() => _menuExpanded = !_menuExpanded);
              },
              child: ClipPath(
                clipper: InwardLeftCurveClipper(),
                child: CustomPaint(
                  size: Size(30, 50),
                  painter: PatternPainter(),
                  child: Container(
                    width: 30, //30
                    height: 50, //60
                    color: Colors.grey.shade300.withOpacity(0.8),
                    child: Center(
                      child: Icon(
                        _menuExpanded ? Icons.chevron_left : Icons.chevron_right,
                        size: 24,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildMenuItems(List<MenuItem> items, {int level = 0}) {
    return items.map((item) {
      //final expanded = _expanded[item.title] ?? false;
      final expanded = _expanded[item.id] ?? false;
      final bool isNivel1 = item.children?.any((c) => c.children != null && c.children!.isNotEmpty) ?? false;
      final bool isNivel2 = !isNivel1 && item.children != null;
      final isSelected = item.route == _selectedRoute;

      if (isNivel1 || isNivel2) {
        return Column(
          children: [
            Container(
              //color: Colors.grey.shade100, // Fondo gris translúcido solo para este ítem
              margin: const EdgeInsets.only(left: 8, right: 8, top: 4),
              decoration: BoxDecoration(
                //border: Border.all(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(15),
                color: Color(0xFFF3F5F8), //Claro
                       //Color(0xFF2A303C), //Oscuro
              ),
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: _menuExpanded ? 16 : 8),
                leading: item.icon != null
                    ? Icon(item.icon, color: Colors.blue, size: 26) //22
                    : null,
                title: _menuExpanded ? Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color.fromARGB(255, 101, 109, 121))) : null, //Claro
                                                                                                                                 //Color(0xFFDEE5EF))) : null, //Oscuro
                trailing: _menuExpanded ? Icon(expanded ? Icons.expand_less : Icons.expand_more) : null,
                //onTap: () => setState(() => _expanded[item.title] = !expanded),
                onTap: () => _toggleExpansion(item.id, appMenuItems),
              ),
            ),
            if (expanded)
              ..._buildMenuItems(item.children!, level: level + 1),
          ],
        );
      }

      return Container(
        margin: const EdgeInsets.only(left: 24), //24
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              color: Colors.grey.shade400,
              width: 1.5,
            ),
          ),
        ),
        child: ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: _menuExpanded ? 28 : 8), //12
          leading: item.icon != null
              ? Tooltip(
                  message: item.title,
                  child: Icon(item.icon, color: isSelected ? Colors.blue : Color(0xFF84909C), size: 24)
                )
              : null,
          title: _menuExpanded
              ? Text(
                  item.title,
                  style: TextStyle(
                    color: isSelected ? Colors.blue : Color(0xFF84909C),
                    fontWeight: isSelected ? FontWeight.bold : null,
                    fontSize: 14, //Tamaño texto item hijo
                  ),
                )
              : null,
          selected: isSelected,
          selectedTileColor: Colors.blue.withOpacity(0.1),
          onTap: () {
            if (item.route != null) {
              setState(() => _selectedRoute = item.route!);
              widget.onItemSelected(item.route!);
            }
          },
        ),
      );
    }).toList();
  }

  Widget _buildUserItem() {
    return Container(
      key: _userTileKey, // Asignamos el Key
      color: Color(0xFFEDE3DF),// Claro //
            //Color(0xFF1E2833), //Fondo Oscuro
      child: ListTile(        
        contentPadding: EdgeInsets.symmetric(horizontal: _menuExpanded ? 16 : 8, vertical: 12),
        leading: const CircleAvatar(
          radius: 20, //16
          backgroundImage: AssetImage('assets/images/user_avatar.png'),
        ),
        title: _menuExpanded
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Marco Xavier', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF2D3E57))), //Claro //
                          //Color(0xFFD4DBDD))), //Oscuro
                  Text('Administrador', style: TextStyle(fontSize: 12, color: Color(0xFF727982))), //Claro //
                      //Colors.grey)), //Oscuro
                ],
              )
            : null,
        trailing: _menuExpanded
            ? Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () {
                      // Acción cambiar contraseña
                    },
                    child: const Icon(Icons.password_outlined, size: 18, color: Color(0xFF84909C)),
                  ),
                  SizedBox(height: 10), // Separación mínima entre íconos (ajustable)
                  GestureDetector(
                    onTap: () {
                      // Acción cerrar sesión
                    },
                    child: const Icon(Icons.logout, size: 18, color: Colors.red),
                  ),
                ],
              )
            : null,
        onTap: !_menuExpanded
            ? () {
                // Obtener la posición del widget tocado
                // Esperamos un frame para asegurarnos de que esté montado
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  final context = _userTileKey.currentContext;
                  if (context == null) {
                    debugPrint("El context está nulo, el widget aún no se montó.");
                    return;
                }

                final RenderBox renderBox = context.findRenderObject() as RenderBox;
                //final Offset offset = renderBox.localToGlobal(Offset.zero);
                final RenderBox overlayBox = Overlay.of(context)!.context.findRenderObject() as RenderBox;
                final Offset offset = renderBox.localToGlobal(Offset.zero, ancestor: overlayBox);
                final Size size = renderBox.size;

                showMenu(
                  context: Overlay.of(context).context,
                  color: Color(0xFFFAF5EE), //Claro //
                        //Color(0xFF222B38), //Oscuro
                  position: RelativeRect.fromLTRB(
                    offset.dx,// + 70,//size.width, // Justo al lado derecho
                    offset.dy,               // A la misma altura
                    0,
                    0,
                  ),
                  items: [
                    const PopupMenuItem(
                      value: 'change',
                      child: ListTile(
                        leading: Icon(Icons.password_outlined, color: Color(0xFF2D3E57)), //Claro  //
                                                                      //Color(0xFFD4DBDD)), //Oscuro
                        title: Text('Cambiar contraseña'),
                      ),
                    ),
                    const PopupMenuItem(
                      value: 'logout',
                      child: ListTile(
                        leading: Icon(Icons.logout, color: Colors.red),
                        title: Text('Cerrar sesión'),
                      ),
                    ),
                  ],
                ).then((value) {
                  if (value == 'change') {
                    // Acción cambiar contraseña
                  } else if (value == 'logout') {
                    // Acción cerrar sesión
                  }
                  });
                });
              }
            : null,
      )
    );
  }
}

class InwardLeftCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(size.width, 0); // Esquina superior derecha
    path.lineTo(0, 0); // Línea superior hacia la izquierda
    path.lineTo(0, size.height - 20); // Baja recto por el borde izquierdo
    path.quadraticBezierTo(
      0, size.height,         // Punto de control (curva desde la esquina)
      25, size.height,        // Punto final más profundo hacia la derecha
    );
    path.lineTo(size.width, size.height); // Línea inferior hacia la derecha
    path.close();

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

    // Reproduce el mismo path del clipper:
    final path = Path();

    path.moveTo(size.width, 0);
    path.lineTo(0, 0);
    path.lineTo(0, size.height - 20);
    path.quadraticBezierTo(0, size.height, 25, size.height);
    path.lineTo(size.width, size.height);
    path.close();

    // Aplica el clip para limitar el área visible:
    canvas.clipPath(path);

    const spacing = 6.0;

    for (double x = -size.height; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x + size.height, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
