import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/providers/agents_provider.dart';
import 'package:valorant_dex/providers/favorites_provider.dart';
import 'package:valorant_dex/screens/agent_detail_screen.dart';
import 'package:valorant_dex/utils/app_theme.dart';
import 'package:valorant_dex/widgets/favorite_agent_tile.dart';
import 'package:valorant_dex/widgets/state_feedback_card.dart';

/// Pantalla que muestra los agentes guardados en favoritos y su estado vacío.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final agentsProvider = context.watch<AgentsProvider>();
    final favorites = context.watch<FavoritesProvider>();
    final favoriteAgents = _resolveFavoriteAgents(
      agentsProvider.agents,
      favorites.favoriteUuids,
    );
    final displayCount = agentsProvider.agents.isEmpty
        ? favorites.favoriteUuids.length
        : favoriteAgents.length;
    final countLabel = displayCount.toString().padLeft(2, '0');

    return Scaffold(
      body: SafeArea(
        child: Padding(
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
                'TUS FAVORITOS',
                style: TextStyle(
                  fontFamily: 'BarlowCondensed',
                  fontWeight: FontWeight.w700,
                  fontSize: 30,
                  color: AppColors.lightText,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Tu selección personal de agentes.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: AppColors.mutedText,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Text(
                      countLabel,
                      style: const TextStyle(
                        fontFamily: 'BarlowCondensed',
                        fontWeight: FontWeight.w700,
                        fontSize: 27,
                        color: AppColors.valorantRed,
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'AGENTES GUARDADOS',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        color: AppColors.lightText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _buildBody(
                  context,
                  agentsProvider: agentsProvider,
                  favorites: favorites,
                  favoriteAgents: favoriteAgents,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Agent> _resolveFavoriteAgents(
    List<Agent> agents,
    List<String> favoriteUuids,
  ) {
    final byUuid = <String, Agent>{
      for (final agent in agents) agent.uuid: agent,
    };
    return [
      for (final uuid in favoriteUuids)
        if (byUuid.containsKey(uuid)) byUuid[uuid]!,
    ];
  }

  Widget _buildBody(
    BuildContext context, {
    required AgentsProvider agentsProvider,
    required FavoritesProvider favorites,
    required List<Agent> favoriteAgents,
  }) {
    if (agentsProvider.isLoading) {
      return const Align(
        alignment: Alignment.topCenter,
        child: StateFeedbackCard(
          tag: 'CARGANDO',
          title: 'Cargando agentes...',
          subtitle: 'La solicitud a la API está en curso.',
          showLoader: true,
        ),
      );
    }
    if (agentsProvider.hasError) {
      return Align(
        alignment: Alignment.topCenter,
        child: StateFeedbackCard(
          tag: 'ERROR DE CONEXIÓN',
          title: 'No se pudieron cargar los agentes.',
          subtitle: 'Comprueba tu conexión e inténtalo de nuevo.',
          actionLabel: 'REINTENTAR',
          onAction: agentsProvider.retry,
        ),
      );
    }
    if (favoriteAgents.isEmpty) {
      return const Align(
        alignment: Alignment.topCenter,
        child: StateFeedbackCard(
          tag: 'SIN FAVORITOS',
          title: 'Aún no guardaste agentes.',
          subtitle: 'Usa el corazón en el detalle de un agente.',
        ),
      );
    }
    return ListView.separated(
      itemCount: favoriteAgents.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final agent = favoriteAgents[index];
        return FavoriteAgentTile(
          agent: agent,
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => AgentDetailScreen(agent: agent),
              ),
            );
          },
          onRemove: () => favorites.removeFavorite(agent.uuid),
        );
      },
    );
  }
}
