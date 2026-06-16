import 'package:flutter/material.dart';

class LocalModel {
  final String nome;
  final String subtitulo;
  final double nota;
  final IconData icon;
  final bool acessivel;
  final String distancia;
  final String avaliacao;

  LocalModel({
    required this.nome,
    required this.subtitulo,
    required this.nota,
    required this.icon,
    this.acessivel = true,
    this.distancia = '',
    this.avaliacao = '',
  });
}

// Dados mockados (simulando um banco de dados)
class LocaisMockData {
  static List<LocalModel> get locaisDestaque => [
    LocalModel(
      nome: 'Hospital Santa Clara',
      subtitulo: 'Acessibilidade total',
      nota: 4.8,
      icon: Icons.local_hospital,
    ),
    LocalModel(
      nome: 'Shopping Center',
      subtitulo: 'Rampas e elevadores',
      nota: 4.6,
      icon: Icons.shopping_bag,
    ),
    LocalModel(
      nome: 'Parque da Cidade',
      subtitulo: 'Piso tátil e banheiros',
      nota: 4.9,
      icon: Icons.park,
    ),
    LocalModel(
      nome: 'Biblioteca Municipal',
      subtitulo: 'Entrada adaptada',
      nota: 4.7,
      icon: Icons.library_books,
    ),
  ];

  static List<LocalModel> get recomendacoes => [
    LocalModel(
      nome: 'Restaurante Sabor & Acessibilidade',
      subtitulo: '★ 4.9 • 200m • Aberto',
      nota: 4.9,
      icon: Icons.restaurant,
    ),
    LocalModel(
      nome: 'Cinema Acessível',
      subtitulo: '★ 4.8 • 500m • Sessões com audiodescrição',
      nota: 4.8,
      icon: Icons.movie,
    ),
    LocalModel(
      nome: 'Farmácia Popular',
      subtitulo: '★ 4.7 • 300m • Entrega acessível',
      nota: 4.7,
      icon: Icons.local_pharmacy,
    ),
  ];

  static List<LocalModel> get locaisProximos => [
    LocalModel(
      nome: 'Shopping Center',
      subtitulo: '',
      nota: 4.8,
      icon: Icons.shopping_bag,
      acessivel: true,
      distancia: '📍 500m',
      avaliacao: '★ 4.8 (234 avaliações)',
    ),
    LocalModel(
      nome: 'Praça Central',
      subtitulo: '',
      nota: 4.9,
      icon: Icons.park,
      acessivel: true,
      distancia: '📍 800m',
      avaliacao: '★ 4.9 (89 avaliações)',
    ),
    LocalModel(
      nome: 'Supermercado Bom Preço',
      subtitulo: '',
      nota: 4.6,
      icon: Icons.store,
      acessivel: true,
      distancia: '📍 1.2km',
      avaliacao: '★ 4.6 (156 avaliações)',
    ),
    LocalModel(
      nome: 'Clínica Vida',
      subtitulo: '',
      nota: 4.7,
      icon: Icons.local_hospital,
      acessivel: true,
      distancia: '📍 1.5km',
      avaliacao: '★ 4.7 (67 avaliações)',
    ),
    LocalModel(
      nome: 'Restaurante Sabor',
      subtitulo: '',
      nota: 4.5,
      icon: Icons.restaurant,
      acessivel: true,
      distancia: '📍 300m',
      avaliacao: '★ 4.5 (98 avaliações)',
    ),
    LocalModel(
      nome: 'Academia Ativa',
      subtitulo: '',
      nota: 4.4,
      icon: Icons.fitness_center,
      acessivel: false,
      distancia: '📍 900m',
      avaliacao: '★ 4.4 (45 avaliações)',
    ),
  ];
}