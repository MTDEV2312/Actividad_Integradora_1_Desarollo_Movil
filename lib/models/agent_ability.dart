/// Representa una habilidad de un agente de VALORANT.
class AgentAbility {
  const AgentAbility({
    required this.slot,
    required this.displayName,
    required this.description,
    this.displayIcon,
  });

  final String slot;
  final String displayName;
  final String description;
  final String? displayIcon;

  factory AgentAbility.fromJson(Map<String, dynamic> json) {
    return AgentAbility(
      slot: json['slot'] as String? ?? '',
      displayName: json['displayName'] as String? ?? '',
      description: json['description'] as String? ?? '',
      displayIcon: json['displayIcon'] as String?,
    );
  }
}
