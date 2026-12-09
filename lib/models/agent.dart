import 'package:valorant_dex/models/agent_ability.dart';
import 'package:valorant_dex/models/agent_role.dart';

/// Representa un agente jugable de VALORANT obtenido desde Valorant-API.
class Agent {
  const Agent({
    required this.uuid,
    required this.displayName,
    required this.description,
    this.displayIcon,
    this.fullPortrait,
    this.role,
    this.abilities = const <AgentAbility>[],
    required this.isPlayableCharacter,
  });

  final String uuid;
  final String displayName;
  final String description;
  final String? displayIcon;
  final String? fullPortrait;
  final AgentRole? role;
  final List<AgentAbility> abilities;
  final bool isPlayableCharacter;

  factory Agent.fromJson(Map<String, dynamic> json) {
    final roleJson = json['role'] as Map<String, dynamic>?;
    final rawAbilities = json['abilities'] as List<dynamic>?;
    final abilities = rawAbilities == null
        ? const <AgentAbility>[]
        : rawAbilities
            .whereType<Map<String, dynamic>>()
            .map(AgentAbility.fromJson)
            .toList();
    return Agent(
      uuid: json['uuid'] as String? ?? '',
      displayName: json['displayName'] as String? ?? '',
      description: json['description'] as String? ?? '',
      displayIcon: json['displayIcon'] as String?,
      fullPortrait: json['fullPortrait'] as String?,
      role: roleJson != null ? AgentRole.fromJson(roleJson) : null,
      abilities: abilities,
      isPlayableCharacter: json['isPlayableCharacter'] as bool? ?? false,
    );
  }
}
