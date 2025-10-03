import 'package:flutter/material.dart';

class ProductosScreen extends StatefulWidget {
  const ProductosScreen({super.key});

  @override
  State<ProductosScreen> createState() => _ProductosScreenState();
}

class _ProductosScreenState extends State<ProductosScreen> {
  // 🔹 Datos de ejemplo (puedes traerlos de API o DB después)
  final List<Map<String, dynamic>> productos = [
    {
      "codigo": 1,
      "nombre": "Papel Wrap",
      "precio": "\$20.000",
      "stock": 100,
      "icon": Icons.inventory_2,
    },
    {
      "codigo": 2,
      "nombre": "Vinilo Cerámico",
      "precio": "\$100.000",
      "stock": 300,
      "icon": Icons.inventory_2,
    },
    {
      "codigo": 3,
      "nombre": "Pintura",
      "precio": "\$120.000",
      "stock": 400,
      "icon": Icons.format_paint,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),

      // 🔹 Header
      appBar: AppBar(
        backgroundColor: const Color(0xff1976d2),
        elevation: 4,
        title: const Text(
          "Productos",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Colors.white, // ✅ Título en blanco
          ),
        ),
        // ✅ Arrow back activo para volver a dashboard
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/dashboard');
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
                "Lista de Productos",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),

          // 🔹 Lista de productos
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: productos.length,
              itemBuilder: (context, index) {
                final p = productos[index];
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
                    leading: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xffe3f2fd),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(p["icon"], color: const Color(0xff1976d2)),
                    ),
                    title: Text(
                      p["nombre"],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Text("Código: ${p["codigo"]}"),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          p["precio"],
                          style: const TextStyle(
                            color: Color(0xff1976d2),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text("Stock: ${p["stock"]}"),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),

      // 🔹 Footer estilo BottomNavigationBar (como lo tenías)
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
