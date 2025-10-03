import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/users_screen.dart';
import 'screens/services_screen.dart';
import 'screens/categories_screen.dart';
import 'screens/products_screen.dart';
import 'screens/roles_screen.dart';
import 'screens/cotizaciones_screen.dart';
import 'screens/pedidos_screen.dart';
import 'screens/proveedores_screen.dart';
import 'screens/metodos_pago_screen.dart';
import 'screens/agenda_screen.dart';
import 'screens/vehiculo_screen.dart';
import 'screens/tiposvehiculo_screen.dart';
import 'screens/marca_screen.dart';
import 'screens/evaluacionservicios_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tunik App',
      theme: ThemeData(primarySwatch: Colors.blue),
      // 🔹 Pantalla inicial
      home: const LoginScreen(),

      // 🔹 Rutas de navegación
      routes: {
        '/dashboard': (context) => const DashboardScreen(),
        '/users': (context) => const UsersScreen(),
        '/services': (context) => const ServicesScreen(),
        '/categories': (context) => const CategoriesScreen(),
        '/products': (context) => const ProductosScreen(),
        '/roles': (context) => const RolesScreen(),
        '/cotizaciones': (context) => const CotizacionesScreen(),
        '/pedidos': (context) => const PedidosScreen(),
        '/proveedores': (context) => const ProveedoresScreen(),
        '/metodospago': (context) => const MetodosPagoScreen(),
        '/agenda': (context) => const AgendaScreen(),
        '/vehiculos': (context) => const VehiculosScreen(),
        '/tipovehiculos': (context) => const TiposVehiculosScreen(),
        '/marcas': (context) => const MarcasScreen(),
        '/evaluacionservicios': (context) => const EvaluacionServiciosScreen(),
      },
    );
  }
}
