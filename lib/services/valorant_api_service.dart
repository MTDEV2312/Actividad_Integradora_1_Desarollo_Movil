import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:valorant_dex/models/agent.dart';

/// Excepción controlada lanzada cuando falla el consumo de Valorant-API.
class ValorantApiException implements Exception {
  const ValorantApiException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Cliente encargado de obtener los datos de agentes desde Valorant-API.
class ValorantApiService {
  ValorantApiService({
    http.Client? client,
    this.timeout = const Duration(seconds: 12),
  }) : _client = client ?? http.Client();

  static const String _baseUrl = 'https://valorant-api.com/v1';

  final http.Client _client;
  final Duration timeout;

  /// Obtiene la lista de agentes jugables en español (`es-MX`).
  Future<List<Agent>> getAgents() async {
    final uri = Uri.parse(
      '$_baseUrl/agents?language=es-MX&isPlayableCharacter=true',
    );

    final http.Response response;
    try {
      response = await _client.get(uri).timeout(timeout);
    } on TimeoutException {
      throw const ValorantApiException(
        'La solicitud tardó demasiado. Inténtalo de nuevo.',
      );
    } on http.ClientException {
      throw const ValorantApiException(
        'No se pudo conectar con Valorant-API.',
      );
    }

    if (response.statusCode != 200) {
      throw ValorantApiException(
        'Valorant-API respondió con HTTP ${response.statusCode}.',
      );
    }

    return _parseAgentsResponse(response);
  }

  List<Agent> _parseAgentsResponse(http.Response response) {
    final Object? decoded;
    try {
      decoded = jsonDecode(utf8.decode(response.bodyBytes));
    } on FormatException {
      throw const ValorantApiException(
        'La respuesta de Valorant-API no tiene un formato JSON válido.',
      );
    }

    if (decoded is! Map<String, dynamic>) {
      throw const ValorantApiException(
        'La respuesta de Valorant-API tiene una estructura inesperada.',
      );
    }

    final data = decoded['data'];
    if (data is! List<dynamic>) {
      throw const ValorantApiException(
        'La respuesta de Valorant-API no contiene una lista de agentes.',
      );
    }

    final agents = <Agent>[];
    for (final item in data) {
      if (item is! Map<String, dynamic>) {
        throw const ValorantApiException(
          'Un elemento de la respuesta no tiene el formato esperado.',
        );
      }
      agents.add(Agent.fromJson(item));
    }
    return agents;
  }
}
