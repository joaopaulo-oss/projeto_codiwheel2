import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class LocalCard extends StatelessWidget {
  final String nome;
  final String distancia;
  final String avaliacao;
  final IconData icon;
  final bool acessivel;

  const LocalCard({
    super.key,
    required this.nome,
    required this.distancia,
    required this.avaliacao,
    required this.icon,
    required this.acessivel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: acessivel ? AppColors.primaryBlue.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: acessivel ? AppColors.primaryBlue : Colors.grey),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(nome, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    const SizedBox(width: 8),
                    if (acessivel)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text('Acessível', style: TextStyle(fontSize: 10, color: AppColors.primaryBlue)),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(distancia, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: Colors.amber),
                    const SizedBox(width: 4),
                    Text(avaliacao, style: const TextStyle(fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.navigation, color: AppColors.primaryBlue),
        ],
      ),
    );
  }
}