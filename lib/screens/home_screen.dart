import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/providers/agents_provider.dart';
import 'package:valorant_dex/screens/agent_detail_screen.dart';
import 'package:valorant_dex/utils/app_theme.dart';
import 'package:valorant_dex/widgets/featured_agent_card.dart';
import 'package:valorant_dex/widgets/home_section_cards.dart';
import 'package:valorant_dex/widgets/state_feedback_card.dart';

/// Pantalla de Inicio con agente destacado, accesos rápidos y agentes populares.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onOpenCatalog,
    required this.onOpenFavorites,
  });

  final VoidCallback onOpenCatalog;
  final VoidCallback onOpenFavorites;

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AgentsProvider>();
    final featuredAgent = _pickFeaturedAgent(provider.agents);
    final popularAgents = _pickPopularAgents(provider.agents, featuredAgent);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 28, 24, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'VALORANTDEX',
                style: TextStyle(
                  fontFamily: 'BarlowCondensed',
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                  color: AppColors.lightText,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'TU GUÍA DE AGENTES',
                style: TextStyle(
                  fontFamily: 'BarlowCondensed',
                  fontWeight: FontWeight.w700,
                  fontSize: 30,
                  color: AppColors.lightText,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Explora el protocolo. Encuentra tu próximo main.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: AppColors.mutedText,
                ),
              ),
              const SizedBox(height: 16),
              if (provider.isLoading)
                const StateFeedbackCard(
                  tag: 'CARGANDO',
                  title: 'Cargando agentes...',
                  subtitle: 'La solicitud a la API está en curso.',
                  showLoader: true,
                )
              else if (provider.hasError)
                StateFeedbackCard(
                  tag: 'ERROR DE CONEXIÓN',
                  title: 'No se pudieron cargar los agentes.',
                  subtitle: 'Comprueba tu conexión e inténtalo de nuevo.',
                  actionLabel: 'REINTENTAR',
                  onAction: provider.retry,
                )
              else if (featuredAgent != null)
                FeaturedAgentCard(
                  agent: featuredAgent,
                  onTap: () => _openDetail(context, featuredAgent),
                ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: HomeQuickActionCard(
                      icon: Icons.grid_view_rounded,
                      title: 'AGENTES',
                      subtitle: 'Explora el roster',
                      onTap: onOpenCatalog,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: HomeQuickActionCard(
                      icon: Icons.favorite_border,
                      title: 'FAVORITOS',
                      subtitle: 'Tu selección',
                      onTap: onOpenFavorites,
                    ),
                  ),
                ],
              ),
              if (popularAgents.isNotEmpty) ...[
                const SizedBox(height: 18),
                const Text(
                  'AGENTES POPULARES',
                  style: TextStyle(
                    fontFamily: 'BarlowCondensed',
                    fontWeight: FontWeight.w700,
                    fontSize: 13,
                    color: AppColors.lightText,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    for (var i = 0; i < popularAgents.length; i++) ...[
                      if (i > 0) const SizedBox(width: 8),
                      Expanded(
                        child: PopularAgentTile(
                          agent: popularAgents[i],
                          onTap: () => _openDetail(context, popularAgents[i]),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Agent? _pickFeaturedAgent(List<Agent> agents) {
    if (agents.isEmpty) {
      return null;
    }
    for (final agent in agents) {
      if (agent.displayName.toLowerCase() == 'jett') {
        return agent;
      }
    }
    return agents.first;
  }

  List<Agent> _pickPopularAgents(List<Agent> agents, Agent? featured) {
    if (agents.isEmpty) {
      return const <Agent>[];
    }
    const preferred = ['sage', 'phoenix', 'sova'];
    final picked = <Agent>[];

    for (final name in preferred) {
      for (final agent in agents) {
        if (agent.uuid != featured?.uuid &&
            agent.displayName.toLowerCase() == name &&
            !picked.any((a) => a.uuid == agent.uuid)) {
          picked.add(agent);
          break;
        }
      }
    }

    for (final agent in agents) {
      if (picked.length >= 3) {
        break;
      }
      if (agent.uuid != featured?.uuid &&
          !picked.any((a) => a.uuid == agent.uuid)) {
        picked.add(agent);
      }
    }
    return picked;
  }

  void _openDetail(BuildContext context, Agent agent) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => AgentDetailScreen(agent: agent)),
    );
  }
}
