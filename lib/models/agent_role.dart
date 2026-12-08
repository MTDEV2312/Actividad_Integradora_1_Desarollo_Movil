/// Representa el rol táctico asignado a un agente de VALORANT.
class AgentRole {
  const AgentRole({
    required this.displayName,
    this.displayIcon,
  });

  final String displayName;
  final String? displayIcon;

  factory AgentRole.fromJson(Map<String, dynamic> json) {
    return AgentRole(
      displayName: json['displayName'] as String? ?? 'Sin rol',
      displayIcon: json['displayIcon'] as String?,
    );
  }
}
