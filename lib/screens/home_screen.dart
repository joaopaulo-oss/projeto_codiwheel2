import 'package:flutter/material.dart';
import '../widgets/destaque_card.dart';
import '../widgets/recomendacao_card.dart';
import '../widgets/logo_widget.dart';
import '../utils/app_colors.dart';
import 'mapa_screen.dart';
import 'locais_proximos_screen.dart';
import 'perfil_screen.dart';
import 'seguranca_screen.dart';
import 'guia_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const InicioScreen(),
    const MapaScreen(),
    const LocaisProximosScreen(),
    const PerfilScreen(),
    const SegurancaScreen(),
    const GuiaScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Mapa'),
          BottomNavigationBarItem(icon: Icon(Icons.place), label: 'Locais'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.security), label: 'Segurança'),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Guia'),
        ],
      ),
    );
  }
}

class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  // Função para mostrar detalhes do local - CORRIGIDA
  void _mostrarDetalhesLocal(
    BuildContext context,
    String nome,
    String endereco,
    double nota,
    String descricao,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Cabeçalho
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(Icons.location_pin, color: AppColors.primaryBlue),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          nome,
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Endereço
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          endereco,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  
                  // Avaliação e acessibilidade
                  Row(
                    children: [
                      const Icon(Icons.star, size: 16, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text('$nota / 5', style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(width: 16),
                      const Icon(Icons.accessibility_new, size: 16, color: Colors.green),
                      const SizedBox(width: 4),
                      const Text('Acessível', style: TextStyle(color: Colors.green)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Descrição
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      descricao,
                      style: const TextStyle(height: 1.4),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Botões de ação
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Abrindo rota para $nome...'),
                                backgroundColor: AppColors.primaryBlue,
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryBlue,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Como Chegar'),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.pop(context);
                            _mostrarAvaliacaoDialog(context, nome);
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: AppColors.primaryBlue),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Avaliar'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // Função para mostrar diálogo de avaliação
  void _mostrarAvaliacaoDialog(BuildContext context, String nome) {
    double avaliacao = 3.0;
    
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text('Avaliar $nome'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('Como foi sua experiência?'),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(5, (index) {
                      return IconButton(
                        icon: Icon(
                          index < avaliacao ? Icons.star : Icons.star_border,
                          color: Colors.amber,
                          size: 40,
                        ),
                        onPressed: () {
                          setState(() {
                            avaliacao = index + 1.0;
                          });
                        },
                      );
                    }),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Nota: ${avaliacao.toStringAsFixed(0)} / 5',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Obrigado por avaliar $nome! ★ ${avaliacao.toStringAsFixed(0)}'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                  ),
                  child: const Text('Enviar'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const LogoWidget(size: 32, showText: true),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primaryBlue,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Nenhuma notificação no momento'),
                  backgroundColor: AppColors.primaryBlue,
                ),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Campo de pesquisa
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Buscar locais acessíveis...'),
                    backgroundColor: AppColors.primaryBlue,
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const TextField(
                  enabled: false,
                  decoration: InputDecoration(
                    hintText: 'Pesquisar locais acessíveis...',
                    prefixIcon: Icon(Icons.search, color: AppColors.primaryBlue),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(16),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Banner principal
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MapaScreen()),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primaryBlue, AppColors.secondaryBlue],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Acessibilidade em Movimento',
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Encontre locais acessíveis perto de você',
                            style: TextStyle(color: Colors.white.withOpacity(0.9)),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'Ver Mapa →',
                              style: TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const LogoWidget(size: 50, showText: false),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Locais em Destaque
            const Text(
              '🌟 Locais em Destaque',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 200,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  GestureDetector(
                    onTap: () => _mostrarDetalhesLocal(
                      context,
                      'Hospital Santa Clara',
                      'Rua Augusta, 500 - Consolação',
                      4.8,
                      'Hospital com acessibilidade total: rampas, elevadores, banheiros adaptados e atendimento prioritário.',
                    ),
                    child: const DestaqueCard(
                      titulo: 'Hospital Santa Clara',
                      subtitulo: 'Acessibilidade total',
                      nota: 4.8,
                      icon: Icons.local_hospital,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _mostrarDetalhesLocal(
                      context,
                      'Shopping Center',
                      'Av. Paulista, 1000 - Bela Vista',
                      4.6,
                      'Shopping com rampas, elevadores, vagas exclusivas e banheiros adaptados em todos os andares.',
                    ),
                    child: const DestaqueCard(
                      titulo: 'Shopping Center',
                      subtitulo: 'Rampas e elevadores',
                      nota: 4.6,
                      icon: Icons.shopping_bag,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _mostrarDetalhesLocal(
                      context,
                      'Parque da Cidade',
                      'Av. Pedro Álvares Cabral - Ibirapuera',
                      4.9,
                      'Parque com piso tátil, banheiros adaptados, trilhas acessíveis e estacionamento exclusivo.',
                    ),
                    child: const DestaqueCard(
                      titulo: 'Parque da Cidade',
                      subtitulo: 'Piso tátil e banheiros',
                      nota: 4.9,
                      icon: Icons.park,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _mostrarDetalhesLocal(
                      context,
                      'Biblioteca Municipal',
                      'Rua da Consolação, 500 - Centro',
                      4.7,
                      'Biblioteca com entrada adaptada, elevador, audiolivros e material em braile.',
                    ),
                    child: const DestaqueCard(
                      titulo: 'Biblioteca Municipal',
                      subtitulo: 'Entrada adaptada',
                      nota: 4.7,
                      icon: Icons.library_books,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Recomendações
            const Text(
              '📌 Recomendações para Você',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
            ),
            const SizedBox(height: 16),

            GestureDetector(
              onTap: () => _mostrarDetalhesLocal(
                context,
                'Restaurante Sabor',
                'Rua Oscar Freire, 200 - Jardins',
                4.9,
                'Restaurante com cardápio em braile, espaço para cadeirantes, banheiro adaptado e atendimento especializado.',
              ),
              child: const RecomendacaoCard(
                titulo: 'Restaurante Sabor',
                subtitulo: '★ 4.9 • 200m • Aberto',
                icon: Icons.restaurant,
              ),
            ),
            const SizedBox(height: 8),

            GestureDetector(
              onTap: () => _mostrarDetalhesLocal(
                context,
                'Cinema Acessível',
                'Shopping Center - 3º andar',
                4.8,
                'Cinema com sessões com audiodescrição, legendas descritivas, espaço para cadeirantes e assentos reservados.',
              ),
              child: const RecomendacaoCard(
                titulo: 'Cinema Acessível',
                subtitulo: '★ 4.8 • 500m • Sessões',
                icon: Icons.movie,
              ),
            ),
            const SizedBox(height: 8),

            GestureDetector(
              onTap: () => _mostrarDetalhesLocal(
                context,
                'Farmácia Popular',
                'Av. Paulista, 1500 - Bela Vista',
                4.7,
                'Farmácia com entrega acessível, entrada adaptada e atendimento preferencial.',
              ),
              child: const RecomendacaoCard(
                titulo: 'Farmácia Popular',
                subtitulo: '★ 4.7 • 300m • Entrega',
                icon: Icons.local_pharmacy,
              ),
            ),
            const SizedBox(height: 16),

            // Dica de ajuda
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const GuiaScreen()),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.help_outline, color: AppColors.primaryBlue, size: 30),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Precisa de ajuda?',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          Text(
                            'Saiba mais sobre seus direitos de acessibilidade',
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios, color: AppColors.primaryBlue, size: 16),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}