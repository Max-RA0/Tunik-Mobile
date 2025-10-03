import 'package:flutter/material.dart';

class VehiculosScreen extends StatefulWidget {
  const VehiculosScreen({super.key});

  @override
  State<VehiculosScreen> createState() => _VehiculosScreenState();
}

class _VehiculosScreenState extends State<VehiculosScreen> {
  final List<Map<String, dynamic>> vehiculos = [
    {
      "placa": "ABC123",
      "modelo": "Civic",
      "marca": "Honda",
      "color": "Rojo",
      "idTipoVehiculo": 1,
      "cedula": "1001001001",
    },
    {
      "placa": "DEF456",
      "modelo": "Rav4",
      "marca": "Toyota",
      "color": "Azul",
      "idTipoVehiculo": 2,
      "cedula": "1001001002",
    },
    {
      "placa": "GHI789",
      "modelo": "F-150",
      "marca": "Ford",
      "color": "Negro",
      "idTipoVehiculo": 3,
      "cedula": "1001001003",
    },
    {
      "placa": "JKL012",
      "modelo": "CBR600",
      "marca": "Honda",
      "color": "Blanco",
      "idTipoVehiculo": 4,
      "cedula": "1001001004",
    },
    {
      "placa": "MNO345",
      "modelo": "Hilux",
      "marca": "Toyota",
      "color": "Gris",
      "idTipoVehiculo": 5,
      "cedula": "1001001005",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Vehículos",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue[700],
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              "Lista de Vehículos",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),

          // 🔹 Lista de Vehículos
          Expanded(
            child: ListView.builder(
              itemCount: vehiculos.length,
              itemBuilder: (context, index) {
                final v = vehiculos[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🔹 Icono del carro
                        Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.blue[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.directions_car,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(width: 12),

                        // 🔹 Info del vehículo
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Primera fila: Placa + Propietario
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Placa: ${v["placa"]}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 15,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.blue[100],
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      "Propietario: ${v["cedula"]}",
                                      style: const TextStyle(
                                        color: Colors.blue,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),

                              // Segunda fila: Modelo, Marca, Color
                              Text(
                                "Modelo: ${v["modelo"]} · Marca: ${v["marca"]} · Color: ${v["color"]}",
                                style: const TextStyle(fontSize: 13),
                              ),

                              // Tercera fila: Tipo de vehículo
                              Text(
                                "TipoVehículo: ${v["idTipoVehiculo"]}",
                                style: const TextStyle(fontSize: 13),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 60),
        ],
      ),

      // 🔹 Footer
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
