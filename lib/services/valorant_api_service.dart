import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:valorant_dex/models/agent.dart';

/// Client for fetching VALORANT agent data from Valorant-API.
class ValorantApiService {
  ValorantApiService({http.Client? client}) : _client = client ?? http.Client();

  static const String _baseUrl = 'https://valorant-api.com/v1';

  final http.Client _client;

  /// Fetches playable agents localized in Spanish (`es-MX`).
  Future<List<Agent>> getAgents() async {
    final uri = Uri.parse(
      '$_baseUrl/agents?language=es-MX&isPlayableCharacter=true',
    );
    final response = await _client.get(uri);
    if (response.statusCode != 200) {
      throw Exception('Valorant-API returned HTTP ${response.statusCode}');
    }
    final decoded =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final data = decoded['data'] as List<dynamic>;
    return data
        .map((item) => Agent.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
