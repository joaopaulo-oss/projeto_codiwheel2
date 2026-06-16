import 'package:flutter/material.dart';
import '../widgets/setting_item.dart';
import '../widgets/logo_widget.dart';
import '../utils/app_colors.dart';

class PerfilScreen extends StatelessWidget {
  const PerfilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const LogoWidget(size: 28, showText: true),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Icon(Icons.person, size: 50, color: AppColors.primaryBlue),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.primaryBlue,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.edit, size: 16, color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text('Ana Silva', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const Text('ana.silva@email.com', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),
            const SettingItem(
              icon: Icons.accessibility_new,
              titulo: 'Configurações de Acessibilidade',
              subtitulo: 'Ativar guia de voz, contraste alto',
            ),
            const SettingItem(
              icon: Icons.history,
              titulo: 'Histórico de Avaliações',
              subtitulo: '12 locais avaliados',
            ),
            const SettingItem(
              icon: Icons.notifications,
              titulo: 'Notificações',
              subtitulo: 'Alertas de acessibilidade',
            ),
            const SettingItem(
              icon: Icons.language,
              titulo: 'Idioma',
              subtitulo: 'Português',
            ),
            const SettingItem(
              icon: Icons.privacy_tip,
              titulo: 'Privacidade',
              subtitulo: 'Gerenciar dados',
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Sair', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}