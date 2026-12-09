import 'package:flutter/foundation.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';

/// Proveedor encargado de cargar y mantener en memoria el catálogo de agentes.
class AgentsProvider extends ChangeNotifier {
  AgentsProvider({ValorantApiService? apiService})
    : _apiService = apiService ?? ValorantApiService();

  final ValorantApiService _apiService;

  List<Agent> _agents = const <Agent>[];
  bool _isLoading = false;
  String? _errorMessage;
  bool _hasLoaded = false;

  List<Agent> get agents => _agents;
  bool get isLoading => _isLoading;
  bool get hasError => _errorMessage != null;
  String? get errorMessage => _errorMessage;
  bool get hasLoaded => _hasLoaded;

  /// Carga los agentes solo una vez para evitar solicitudes repetidas a la API.
  Future<void> loadAgents() async {
    if (_isLoading || _hasLoaded) {
      return;
    }
    await _fetchAgents();
  }

  /// Vuelve a intentar la carga de agentes cuando ocurrió un error previo.
  Future<void> retry() async {
    if (_isLoading) {
      return;
    }
    await _fetchAgents();
  }

  Future<void> _fetchAgents() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _agents = await _apiService.getAgents();
      _hasLoaded = true;
    } catch (error) {
      _errorMessage = error.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
