import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import '../utils/app_colors.dart';

class SegurancaScreen extends StatefulWidget {
  const SegurancaScreen({super.key});

  @override
  State<SegurancaScreen> createState() => _SegurancaScreenState();
}

class _SegurancaScreenState extends State<SegurancaScreen> {
  bool _compartilhamentoAtivo = false;
  bool _isLoading = false;
  String _ultimaLocalizacao = 'Desconhecida';
  
  // Lista de contatos de confiança
  List<Map<String, String>> _contatos = [
    {
      'nome': 'Maria Santos',
      'telefone': '+55 11 91234-5678',
      'status': 'Ativo',
    },
    {
      'nome': 'João Pereira',
      'telefone': '+55 11 98765-4321',
      'status': 'Ativo',
    },
    {
      'nome': 'Carla Oliveira',
      'telefone': '+55 11 99876-5432',
      'status': 'Ativo',
    },
  ];

  @override
  void initState() {
    super.initState();
    _verificarPermissaoLocalizacao();
  }

  // Verificar permissão de localização
  Future<void> _verificarPermissaoLocalizacao() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _compartilhamentoAtivo = false;
      });
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          _compartilhamentoAtivo = false;
        });
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _compartilhamentoAtivo = false;
      });
      return;
    }

    // Se já tem permissão, verifica se o compartilhamento estava ativo
    setState(() {
      _compartilhamentoAtivo = _compartilhamentoAtivo;
    });
  }

  // Ativar compartilhamento de localização
  Future<void> _ativarCompartilhamento() async {
    setState(() {
      _isLoading = true;
    });

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Ative a localização do seu dispositivo nas configurações'),
            backgroundColor: Colors.orange,
          ),
        );
        setState(() {
          _isLoading = false;
        });
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Permissão de localização negada'),
              backgroundColor: Colors.red,
            ),
          );
          setState(() {
            _isLoading = false;
          });
          return;
        }
      }

      // Pegar localização atual
      Position position = await Geolocator.getCurrentPosition();
      _ultimaLocalizacao = 'Lat: ${position.latitude.toStringAsFixed(4)}, Lng: ${position.longitude.toStringAsFixed(4)}';
      
      setState(() {
        _compartilhamentoAtivo = true;
        _isLoading = false;
      });

      // Iniciar monitoramento de localização em tempo real
      _iniciarMonitoramentoLocalizacao();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Compartilhamento ativado! Localização: $_ultimaLocalizacao'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Erro ao ativar localização: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // Monitorar localização em tempo real
  void _iniciarMonitoramentoLocalizacao() {
    // Simular atualização de localização a cada 30 segundos
    Future.delayed(const Duration(seconds: 30), () {
      if (_compartilhamentoAtivo && mounted) {
        _atualizarLocalizacao();
      }
    });
  }

  Future<void> _atualizarLocalizacao() async {
    try {
      Position position = await Geolocator.getCurrentPosition();
      setState(() {
        _ultimaLocalizacao = 'Lat: ${position.latitude.toStringAsFixed(4)}, Lng: ${position.longitude.toStringAsFixed(4)}';
      });
      
      // Em um app real, enviaria para servidor/contatos
      print('Localização atualizada: $_ultimaLocalizacao');
      
      // Continuar monitorando
      _iniciarMonitoramentoLocalizacao();
    } catch (e) {
      print('Erro ao atualizar localização: $e');
    }
  }

  // Desativar compartilhamento
  void _desativarCompartilhamento() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Desativar Compartilhamento'),
          content: const Text('Tem certeza que deseja parar de compartilhar sua localização?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _compartilhamentoAtivo = false;
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Compartilhamento de localização desativado'),
                    backgroundColor: Colors.orange,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text('Desativar'),
            ),
          ],
        );
      },
    );
  }

  // Adicionar novo contato
  void _adicionarContato() {
    final nomeController = TextEditingController();
    final telefoneController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Adicionar Contato de Confiança'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome completo',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: telefoneController,
                decoration: const InputDecoration(
                  labelText: 'Telefone',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.phone),
                ),
                keyboardType: TextInputType.phone,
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
                if (nomeController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Digite o nome do contato')),
                  );
                  return;
                }
                if (telefoneController.text.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Digite o telefone')),
                  );
                  return;
                }
                
                setState(() {
                  _contatos.add({
                    'nome': nomeController.text,
                    'telefone': telefoneController.text,
                    'status': 'Ativo',
                  });
                });
                
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${nomeController.text} adicionado aos contatos de confiança'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
              ),
              child: const Text('Adicionar'),
            ),
          ],
        );
      },
    );
  }

  // Remover contato
  void _removerContato(int index) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Remover Contato'),
          content: Text('Tem certeza que deseja remover ${_contatos[index]['nome']} dos contatos de confiança?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _contatos.removeAt(index);
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Contato removido com sucesso'),
                    backgroundColor: Colors.orange,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text('Remover'),
            ),
          ],
        );
      },
    );
  }

  // Botão de emergência
  void _emergencia() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Row(
            children: const [
              Icon(Icons.warning, color: Colors.red, size: 30),
              SizedBox(width: 8),
              Text('EMERGÊNCIA'),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Socorro! Ajuda necessária!', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Sua localização será compartilhada com:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    ..._contatos.map((contato) => 
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text('• ${contato['nome']} - ${contato['telefone']}'),
                      ),
                    ),
                    const SizedBox(height: 8),
                    if (_compartilhamentoAtivo)
                      Text(
                        '📍 Localização atual: $_ultimaLocalizacao',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                  ],
                ),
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
                // Simular envio de alerta
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('ALERTA DE EMERGÊNCIA enviado para ${_contatos.length} contatos!'),
                    backgroundColor: Colors.red,
                    duration: const Duration(seconds: 4),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              child: const Text('Enviar Alerta'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Segurança'),
        backgroundColor: Colors.white,
        foregroundColor: AppColors.primaryBlue,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Card de Compartilhamento de Localização
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _compartilhamentoAtivo 
                      ? [Colors.green, Colors.green.shade700]
                      : [AppColors.primaryBlue, AppColors.secondaryBlue],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        _compartilhamentoAtivo ? Icons.location_on : Icons.location_off,
                        color: Colors.white,
                        size: 40,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Compartilhamento de Localização',
                              style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _compartilhamentoAtivo 
                                  ? 'Compartilhando localização em tempo real' 
                                  : 'Ative para compartilhar sua localização com contatos de confiança',
                              style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 12),
                            ),
                            if (_compartilhamentoAtivo) ...[
                              const SizedBox(height: 8),
                              Text(
                                '📍 $_ultimaLocalizacao',
                                style: const TextStyle(color: Colors.white, fontSize: 11),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isLoading 
                          ? null 
                          : (_compartilhamentoAtivo ? _desativarCompartilhamento : _ativarCompartilhamento),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: _compartilhamentoAtivo ? Colors.red : AppColors.primaryBlue,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: _isLoading
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(
                              _compartilhamentoAtivo ? 'Desativar Agora' : 'Ativar Agora',
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Contatos de Confiança
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Contatos de Confiança',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
                ),
                GestureDetector(
                  onTap: _adicionarContato,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primaryBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.add, size: 16, color: AppColors.primaryBlue),
                        SizedBox(width: 4),
                        Text('Adicionar', style: TextStyle(color: AppColors.primaryBlue)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            
            // Lista de contatos
            if (_contatos.isEmpty)
              Container(
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.people_outline, size: 50, color: Colors.grey),
                    SizedBox(height: 12),
                    Text('Nenhum contato adicionado'),
                    Text('Clique em Adicionar para começar', style: TextStyle(fontSize: 12)),
                  ],
                ),
              )
            else
              ..._contatos.asMap().entries.map((entry) {
                int index = entry.key;
                Map<String, String> contato = entry.value;
                return GestureDetector(
                  onLongPress: () => _removerContato(index),
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.primaryBlue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.person, color: AppColors.primaryBlue),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                contato['nome']!,
                                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                contato['telefone']!,
                                style: const TextStyle(fontSize: 12, color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.primaryBlue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.check_circle, size: 12, color: Colors.green),
                              const SizedBox(width: 4),
                              Text(
                                contato['status']!,
                                style: const TextStyle(fontSize: 11, color: AppColors.primaryBlue),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () => _removerContato(index),
                          child: const Icon(Icons.delete_outline, color: Colors.red),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            
            const SizedBox(height: 16),
            
            // Botão de Emergência
            GestureDetector(
              onTap: _emergencia,
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.red[200]!),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.emergency, color: Colors.red, size: 40),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Botão de Emergência',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.red),
                          ),
                          Text(
                            'Envia alerta com sua localização para todos os contatos',
                            style: TextStyle(fontSize: 12, color: Colors.red.shade700),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward, color: Colors.red),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Dica: como remover contato
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.info_outline, size: 16, color: Colors.grey),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Pressione qualquer contato por alguns segundos para removê-lo',
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}