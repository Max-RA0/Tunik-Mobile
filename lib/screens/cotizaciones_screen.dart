import 'package:flutter/material.dart';

class CotizacionesScreen extends StatefulWidget {
  const CotizacionesScreen({super.key});

  @override
  State<CotizacionesScreen> createState() => _CotizacionesScreenState();
}

class _CotizacionesScreenState extends State<CotizacionesScreen> {
  bool isDark = false;

  final List<Map<String, dynamic>> cotizaciones = [
    {
      "placa": "NTJ342",
      "total": 150000,
      "metodo": "Efectivo",
      "fecha": "01/09/2025",
      "estado": "Aprobado",
      "detalle": [
        {"id": 1, "servicio": "Lavado Premium", "precio": 50000},
        {"id": 2, "servicio": "Vinilos", "precio": 100000},
      ],
    },
    {
      "placa": "NYT422",
      "total": 130000,
      "metodo": "Transferencia",
      "fecha": "31/08/2025",
      "estado": "Pendiente",
      "detalle": [
        {"id": 3, "servicio": "Pulida", "precio": 80000},
        {"id": 4, "servicio": "Lavado", "precio": 50000},
      ],
    },
  ];

  Color getEstadoColor(String estado) {
    if (estado == "Aprobado") return const Color(0xFF43A047);
    if (estado == "Pendiente") return const Color(0xFFFBC02D);
    return Colors.grey;
  }

  Color getEstadoTextColor(String estado) {
    return estado == "Pendiente" ? Colors.black : Colors.white;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF1e1e2f)
          : const Color(0xFFF5F6FA),

      // 🔹 Header
      appBar: AppBar(
        backgroundColor: const Color(0xFF1976D2),
        title: const Text(
          "Cotizaciones",
          style: TextStyle(
            color: Colors.white, // 🔹 Texto blanco
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pushReplacementNamed(context, "/dashboard");
          },
        ),
      ),

      // 🔹 Lista de Cotizaciones
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Lista de Cotizaciones",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey, // 🔹 Gris como en los demás
              ),
            ),
          ),
          ...cotizaciones.map((c) {
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              child: ExpansionTile(
                tilePadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      c["placa"],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Total: \$${c["total"]}",
                      style: const TextStyle(color: Color(0xFF1976D2)),
                    ),
                    Text(
                      "Método: ${c["metodo"]}",
                      style: const TextStyle(fontSize: 13, color: Colors.grey),
                    ),
                  ],
                ),
                trailing: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      c["fecha"],
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: getEstadoColor(c["estado"]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        c["estado"],
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: getEstadoTextColor(c["estado"]),
                        ),
                      ),
                    ),
                  ],
                ),
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    child: Table(
                      border: TableBorder.all(color: Colors.grey.shade300),
                      columnWidths: const {
                        0: FixedColumnWidth(80),
                        1: FlexColumnWidth(),
                        2: FixedColumnWidth(100),
                      },
                      children: [
                        const TableRow(
                          decoration: BoxDecoration(color: Color(0xFFE3F2FD)),
                          children: [
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                "ID Detalle",
                                style: TextStyle(
                                  color: Color(0xFF1976D2),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                "Servicio",
                                style: TextStyle(
                                  color: Color(0xFF1976D2),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.all(8.0),
                              child: Text(
                                "Precio",
                                style: TextStyle(
                                  color: Color(0xFF1976D2),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        ...c["detalle"].map<TableRow>((d) {
                          return TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("${d["id"]}"),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(d["servicio"]),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text("\$${d["precio"]}"),
                              ),
                            ],
                          );
                        }).toList(),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),

      // 🔹 Footer (Bottom Nav)
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF1976D2),
        unselectedItemColor: Colors.grey,
        onTap: (i) {
          if (i == 0) {
            Navigator.pushReplacementNamed(context, "/dashboard");
          } else if (i == 1) {
            // Buscar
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
