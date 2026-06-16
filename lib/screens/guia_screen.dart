import 'package:flutter/material.dart';
import '../widgets/guide_card.dart';

class GuiaScreen extends StatelessWidget {
  const GuiaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Guia de Acessibilidade')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          GuideCard(
            titulo: 'Lei Brasileira de Inclusão',
            subtitulo: 'Conheça seus direitos garantidos pela Lei 13.146/2015',
            icon: Icons.gavel,
            conteudo: 'A LBI assegura condições de igualdade e exercício de direitos para pessoas com deficiência.',
          ),
          GuideCard(
            titulo: 'Símbolos de Acessibilidade',
            subtitulo: 'Entenda cada símbolo e sua importância',
            icon: Icons.info,
            conteudo: '♿ Acesso para cadeirantes | 🅿️ Estacionamento | 👁️ Deficiência visual | 👂 Deficiência auditiva',
          ),
          GuideCard(
            titulo: 'Dicas para Estabelecimentos',
            subtitulo: 'Como tornar seu local mais acessível',
            icon: Icons.storefront,
            conteudo: '✓ Rampas com inclinação correta\n✓ Portas largas (mínimo 80cm)\n✓ Banheiros adaptados\n✓ Piso tátil\n✓ Cardápio em braile',
          ),
          GuideCard(
            titulo: 'Direitos no Transporte',
            subtitulo: 'Informações sobre mobilidade urbana',
            icon: Icons.directions_bus,
            conteudo: '• Assentos prioritários\n• Elevadores e rampas\n• Isenção de tarifas\n• Transporte escolar gratuito',
          ),
          GuideCard(
            titulo: 'Canais de Denúncia',
            subtitulo: 'Saiba onde reportar violações',
            icon: Icons.report_problem,
            conteudo: '📞 Disque 100\n📱 Ministério Público\n🏢 Defensoria Pública',
          ),
        ],
      ),
    );
  }
}