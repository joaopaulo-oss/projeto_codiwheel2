import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class GuideCard extends StatelessWidget {
  final String titulo;
  final String subtitulo;
  final IconData icon;
  final String conteudo;

  const GuideCard({
    super.key,
    required this.titulo,
    required this.subtitulo,
    required this.icon,
    required this.conteudo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4),
        ],
      ),
      child: ExpansionTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primaryBlue),
        ),
        title: Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitulo, style: const TextStyle(fontSize: 12)),
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(conteudo, style: const TextStyle(height: 1.5)),
          ),
        ],
      ),
    );
  }
}