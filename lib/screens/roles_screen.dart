import 'package:flutter/material.dart';

class RolesScreen extends StatefulWidget {
  const RolesScreen({super.key});

  @override
  State<RolesScreen> createState() => _RolesScreenState();
}

class _RolesScreenState extends State<RolesScreen> {
  // 🔹 Datos de ejemplo
  final List<Map<String, dynamic>> roles = [
    {"id": "01", "descripcion": "Administrador Global", "clase": "admin"},
    {"id": "02", "descripcion": "Empleado", "clase": "empleado"},
    {"id": "03", "descripcion": "Usuario", "clase": "usuario"},
  ];

  Color getBadgeColor(String clase) {
    switch (clase) {
      case "admin":
        return Colors.red.shade600;
      case "empleado":
        return Colors.amber.shade600;
      case "usuario":
        return Colors.green.shade600;
      default:
        return Colors.grey;
    }
  }

  Color getBadgeTextColor(String clase) {
    return clase == "empleado" ? Colors.black : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),

      // 🔹 Header
      appBar: AppBar(
        backgroundColor: const Color(0xff1976d2),
        elevation: 4,
        title: const Text(
          "Roles",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.white, // 🔹 Texto en blanco
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacementNamed(context, "/dashboard");
          },
        ),
      ),

      // 🔹 Body
      body: Column(
        children: [
          const SizedBox(height: 12),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Lista de Roles",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey, // 🔹 Gris como en los demás
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // 🔹 Lista de roles
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: roles.length,
              itemBuilder: (context, index) {
                final rol = roles[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: ListTile(
                    title: Text(
                      rol["descripcion"],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Text("ID: ${rol["id"]}"),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: getBadgeColor(rol["clase"]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        rol["descripcion"],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: getBadgeTextColor(rol["clase"]),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // 🔹 Footer estilo BottomNavigationBar
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacementNamed(context, '/dashboard');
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
