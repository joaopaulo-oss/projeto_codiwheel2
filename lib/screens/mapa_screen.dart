import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MapaScreen extends StatefulWidget {
  const MapaScreen({super.key});

  @override
  State<MapaScreen> createState() => _MapaScreenState();
}

class _MapaScreenState extends State<MapaScreen> {
  LatLng _currentPosition = const LatLng(-23.5505, -46.6333); // São Paulo
  bool _isLoading = true;
  late MapController _mapController;
  
  // Controlador da pesquisa
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, dynamic>> _searchResults = [];
  bool _isSearching = false;
  bool _showResults = false;

  // Lista de marcadores fixos
  final List<Marker> _markers = [
    const Marker(
      point: LatLng(-23.5615, -46.6550),
      width: 40,
      height: 40,
      child: Icon(Icons.shopping_bag, color: Color(0xFF1E88E5), size: 35),
    ),
    const Marker(
      point: LatLng(-23.5881, -46.6580),
      width: 40,
      height: 40,
      child: Icon(Icons.park, color: Colors.green, size: 35),
    ),
    const Marker(
      point: LatLng(-23.5530, -46.6630),
      width: 40,
      height: 40,
      child: Icon(Icons.local_hospital, color: Colors.red, size: 35),
    ),
    const Marker(
      point: LatLng(-23.5630, -46.6760),
      width: 40,
      height: 40,
      child: Icon(Icons.restaurant, color: Color(0xFF1E88E5), size: 35),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _getUserLocation();
    _mapController = MapController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _getUserLocation() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        setState(() => _isLoading = false);
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() => _isLoading = false);
          return;
        }
      }

      Position position = await Geolocator.getCurrentPosition();
      setState(() {
        _currentPosition = LatLng(position.latitude, position.longitude);
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      print('Erro ao pegar localização: $e');
    }
  }

  // Função para pesquisar local usando Nominatim (OpenStreetMap)
  Future<void> _searchLocation(String query) async {
    if (query.isEmpty) return;

    setState(() {
      _isSearching = true;
      _showResults = true;
    });

    try {
      // Usando API gratuita do Nominatim (OpenStreetMap)
      final url = 'https://nominatim.openstreetmap.org/search?q=${Uri.encodeComponent(query)}&format=json&limit=5&addressdetails=1&countrycodes=br';
      
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        setState(() {
          _searchResults = data.map((item) => {
            'nome': item['display_name'],
            'lat': double.parse(item['lat']),
            'lon': double.parse(item['lon']),
          }).toList();
          _isSearching = false;
        });
      } else {
        setState(() {
          _searchResults = [];
          _isSearching = false;
        });
      }
    } catch (e) {
      print('Erro na pesquisa: $e');
      setState(() {
        _searchResults = [];
        _isSearching = false;
      });
    }
  }

  // Função para ir para o local pesquisado
  void _goToLocation(double lat, double lon, String nome) {
    final position = LatLng(lat, lon);
    
    // Move a câmera para o local
    _mapController.move(position, 15);
    
    // Fecha a lista de resultados
    setState(() {
      _showResults = false;
      _searchController.clear();
    });
    
    // Mostra um snackbar com confirmação
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('📍 Navegando para: $nome'),
        backgroundColor: const Color(0xFF1E88E5),
        duration: const Duration(seconds: 2),
      ),
    );
    
    // Adiciona um marcador temporário no local pesquisado
    _addTemporaryMarker(position, nome);
  }

  // Adiciona marcador temporário
  void _addTemporaryMarker(LatLng position, String nome) {
    // Em uma implementação real, você adicionaria um marcador dinâmico
    // Por enquanto, apenas mostramos a localização
    print('Marcador temporário em: $nome - $position');
  }

  void _goToUserLocation() {
    _mapController.move(_currentPosition, 15);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Centralizando na sua localização...'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(
            color: Color(0xFF1E88E5),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mapa Interativo'),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF1E88E5),
        centerTitle: true,
        elevation: 1,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                // Barra de pesquisa
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      if (value.length >= 3) {
                        _searchLocation(value);
                      } else {
                        setState(() {
                          _searchResults = [];
                          _showResults = false;
                        });
                      }
                    },
                    decoration: InputDecoration(
                      hintText: 'Pesquisar cidade, rua ou local...',
                      prefixIcon: const Icon(Icons.search, color: Color(0xFF1E88E5)),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear, color: Colors.grey),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {
                                  _searchResults = [];
                                  _showResults = false;
                                });
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.all(16),
                    ),
                  ),
                ),
                
                // Lista de resultados da pesquisa
                if (_showResults && _searchResults.isNotEmpty)
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    constraints: const BoxConstraints(maxHeight: 200),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                        ),
                      ],
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _searchResults.length,
                      itemBuilder: (context, index) {
                        final result = _searchResults[index];
                        return ListTile(
                          leading: const Icon(Icons.location_on, color: Color(0xFF1E88E5)),
                          title: Text(
                            result['nome'],
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: const Icon(Icons.arrow_forward, size: 16),
                          onTap: () => _goToLocation(
                            result['lat'],
                            result['lon'],
                            result['nome'],
                          ),
                        );
                      },
                    ),
                  ),
                
                if (_isSearching && _showResults)
                  Container(
                    margin: const EdgeInsets.only(top: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      children: [
                        SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Color(0xFF1E88E5),
                          ),
                        ),
                        SizedBox(width: 12),
                        Text('Buscando...'),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      body: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: _currentPosition,
          initialZoom: 14,
          interactionOptions: const InteractionOptions(
            flags: InteractiveFlag.all,
          ),
        ),
        children: [
          // Camada do mapa (OpenStreetMap - gratuito)
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.codiwheel.app',
            additionalOptions: const {
              'attribution': '© OpenStreetMap contributors',
            },
          ),
          
          // Camada de marcadores
          MarkerLayer(
            markers: _markers,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _goToUserLocation,
        backgroundColor: const Color(0xFF1E88E5),
        child: const Icon(Icons.my_location, color: Colors.white),
      ),
    );
  }
}