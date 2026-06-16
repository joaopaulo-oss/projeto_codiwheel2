import 'package:flutter/material.dart';
import '../widgets/local_card.dart';

class LocaisProximosScreen extends StatelessWidget {
  const LocaisProximosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Locais Próximos')),
      body: ListView(
        children: [
          LocalCard(
            nome: 'Shopping Center',
            distancia: '📍 500m',
            avaliacao: '★ 4.8 (234 avaliações)',
            icon: Icons.shopping_bag,
            acessivel: true,
          ),
          LocalCard(
            nome: 'Praça Central',
            distancia: '📍 800m',
            avaliacao: '★ 4.9 (89 avaliações)',
            icon: Icons.park,
            acessivel: true,
          ),
          LocalCard(
            nome: 'Supermercado Bom Preço',
            distancia: '📍 1.2km',
            avaliacao: '★ 4.6 (156 avaliações)',
            icon: Icons.store,
            acessivel: true,
          ),
          LocalCard(
            nome: 'Clínica Vida',
            distancia: '📍 1.5km',
            avaliacao: '★ 4.7 (67 avaliações)',
            icon: Icons.local_hospital,
            acessivel: true,
          ),
          LocalCard(
            nome: 'Academia Ativa',
            distancia: '📍 900m',
            avaliacao: '★ 4.4 (45 avaliações)',
            icon: Icons.fitness_center,
            acessivel: false,
          ),
        ],
      ),
    );
  }
}