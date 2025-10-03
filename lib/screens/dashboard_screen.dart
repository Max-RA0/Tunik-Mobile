import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool isDark = false;

  final List<Map<String, dynamic>> categories = [
    {"label": "Usuarios", "icon": Icons.group, "color": const Color(0xFF1976D2), "route": "/users"},
    {"label": "Servicios", "icon": Icons.build, "color": const Color(0xFF43A047), "route": "/services"},
    {"label": "Categorías", "icon": Icons.category, "color": const Color(0xFFFB8C00), "route": "/categories"},
    {"label": "Productos", "icon": Icons.inventory_2, "color": const Color(0xFF8E24AA), "route": "/products"},
    {"label": "Roles", "icon": Icons.admin_panel_settings, "color": const Color(0xFFE53935), "route": "/roles"},
    {"label": "Cotizaciones", "icon": Icons.request_quote, "color": const Color(0xFF3949AB), "route": "/cotizaciones"},
    {"label": "Pedidos", "icon": Icons.shopping_cart, "color": const Color(0xFF6D4C41), "route": "/pedidos"},
    {"label": "Proveedores", "icon": Icons.business, "color": const Color(0xFF00897B), "route": "/proveedores"},
    {"label": "Métodos de Pago", "icon": Icons.payments, "color": const Color(0xFFFBC02D), "route": "/metodospago"},
    {"label": "Agenda", "icon": Icons.event, "color": const Color(0xFF5E35B1), "route": "/agenda"},
    {"label": "Vehículos", "icon": Icons.directions_car, "color": const Color(0xFF0277BD), "route": "/vehiculos"},
    {"label": "Tipos de Vehículo", "icon": Icons.commute, "color": const Color(0xFF7CB342), "route": "/tipovehiculos"},
    {"label": "Marcas", "icon": Icons.directions_car_filled, "color": Colors.green, "route": "/marcas"},
    {"label": "Evaluación", "icon": Icons.star_rate, "color": const Color(0xFFC2185B), "route": "/evaluacionservicios"},
  ];

  int _bottomIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF1e1e2f) : const Color(0xFFF5F6FA),

      // 🔹 Header
      appBar: AppBar(
        automaticallyImplyLeading: false, // ❌ Quita el arrow back
        backgroundColor: isDark ? const Color(0xFF2c2c3e) : Colors.white,
        elevation: 3,
        title: Row(
          children: [
            const CircleAvatar(
              backgroundColor: Color(0xFF1976D2),
              child: Icon(Icons.person, color: Colors.white),
            ),
            const SizedBox(width: 10),
            Text(
              "Administrador Global",
              style: TextStyle(
                color: isDark ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
            // 🔽 Menú desplegable
            PopupMenuButton<String>(
              icon: Icon(Icons.arrow_drop_down, color: isDark ? Colors.white : Colors.black87),
              onSelected: (value) {
                if (value == 'perfil') {
                  Navigator.pushNamed(context, '/perfil');
                } else if (value == 'logout') {
                  Navigator.pushReplacementNamed(context, '/login');
                }
              },
              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'perfil',
                  child: Row(
                    children: [
                      Icon(Icons.account_circle, color: Colors.black54),
                      SizedBox(width: 8),
                      Text("Perfil"),
                    ],
                  ),
                ),
                const PopupMenuItem(
                  value: 'logout',
                  child: Row(
                    children: [
                      Icon(Icons.logout, color: Colors.black54),
                      SizedBox(width: 8),
                      Text("Cerrar sesión"),
                    ],
                  ),
                ),
              ],
            ),
            const Spacer(),
            IconButton(
              icon: Icon(Icons.brightness_2, color: isDark ? Colors.white : Colors.black87),
              onPressed: () {
                setState(() {
                  isDark = !isDark;
                });
              },
            ),
          ],
        ),
      ),

      // 🔹 Grid de categorías
      body: GridView.builder(
        padding: const EdgeInsets.all(18),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // 2 columnas
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
          childAspectRatio: 1,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final cat = categories[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, cat["route"]);
            },
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF2c2c3e) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(isDark ? 0.4 : 0.08),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(cat["icon"], color: cat["color"], size: 40),
                  const SizedBox(height: 10),
                  Text(
                    cat["label"],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                      color: isDark ? Colors.white : Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),

      // 🔹 Footer / Bottom nav
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: isDark ? const Color(0xFF2c2c3e) : Colors.white,
        selectedItemColor: const Color(0xFF1976D2),
        unselectedItemColor: isDark ? Colors.white70 : Colors.black54,
        currentIndex: _bottomIndex,
        onTap: (i) {
          setState(() {
            _bottomIndex = i;
          });
          if (i == 0) {
            Navigator.pushReplacementNamed(context, "/dashboard");
          } else if (i == 1) {
            // aquí iría búsqueda
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Buscar"),
        ],
      ),
    );
  }
}
