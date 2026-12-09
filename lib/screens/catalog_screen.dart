import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:valorant_dex/models/agent.dart';
import 'package:valorant_dex/providers/agents_provider.dart';
import 'package:valorant_dex/screens/agent_detail_screen.dart';
import 'package:valorant_dex/services/valorant_api_service.dart';
import 'package:valorant_dex/utils/app_theme.dart';
import 'package:valorant_dex/widgets/agent_card.dart';
import 'package:valorant_dex/widgets/agent_search_bar.dart';
import 'package:valorant_dex/widgets/role_filter_bar.dart';
import 'package:valorant_dex/widgets/state_feedback_card.dart';

/// Pantalla que muestra el catálogo de agentes jugables en una grilla de 2 columnas.
class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key, this.apiService});

  final ValorantApiService? apiService;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _searchFormKey = GlobalKey<FormState>();
  final _searchController = TextEditingController();
  late AgentsProvider _provider;
  bool _ownsProvider = false;
  bool _initialized = false;
  String _searchQuery = '';
  String _selectedRole = RoleFilterBar.allRoles;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) {
      return;
    }
    _initialized = true;
    if (widget.apiService != null) {
      _provider = AgentsProvider(apiService: widget.apiService)..loadAgents();
      _ownsProvider = true;
      return;
    }
    try {
      _provider = Provider.of<AgentsProvider>(context, listen: false);
      if (!_provider.hasLoaded && !_provider.isLoading) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            _provider.loadAgents();
          }
        });
      }
    } on ProviderNotFoundException {
      _provider = AgentsProvider()..loadAgents();
      _ownsProvider = true;
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    if (_ownsProvider) {
      _provider.dispose();
    }
    super.dispose();
  }

  /// Valida el formulario de búsqueda antes de aplicar el filtro.
  void _submitSearch() {
    if (!(_searchFormKey.currentState?.validate() ?? false)) {
      return;
    }
    setState(() {
      _searchQuery = _searchController.text.trim().toLowerCase();
    });
  }

  /// Limpia el campo de búsqueda, su validación y restaura el catálogo.
  void _clearSearch() {
    _searchController.clear();
    _searchFormKey.currentState?.reset();
    setState(() {
      _searchQuery = '';
    });
  }

  /// Filtra la lista cargada de agentes según el rol y la búsqueda activos.
  List<Agent> _filterAgents(List<Agent> agents) {
    return agents.where((agent) {
      final matchesRole =
          _selectedRole == RoleFilterBar.allRoles ||
          (agent.role?.displayName.trim().toUpperCase() ?? '') == _selectedRole;
      final matchesSearch =
          _searchQuery.isEmpty ||
          agent.displayName.toLowerCase().contains(_searchQuery);
      return matchesRole && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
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
                'AGENTES',
                style: TextStyle(
                  fontFamily: 'BarlowCondensed',
                  fontWeight: FontWeight.w700,
                  fontSize: 30,
                  color: AppColors.lightText,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Encuentra el agente que se adapta a tu estilo.',
                style: TextStyle(
                  fontFamily: 'Inter',
                  fontWeight: FontWeight.w400,
                  fontSize: 12,
                  color: AppColors.mutedText,
                ),
              ),
              const SizedBox(height: 16),
              AgentSearchBar(
                formKey: _searchFormKey,
                controller: _searchController,
                hasActiveFilter: _searchQuery.isNotEmpty,
                onSubmit: _submitSearch,
                onClear: _clearSearch,
              ),
              const SizedBox(height: 12),
              RoleFilterBar(
                selectedRole: _selectedRole,
                onSelected: (role) {
                  setState(() {
                    _selectedRole = role;
                  });
                },
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ListenableBuilder(
                  listenable: _provider,
                  builder: (context, _) {
                    if (_provider.isLoading) {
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
                    if (_provider.hasError) {
                      return Align(
                        alignment: Alignment.topCenter,
                        child: StateFeedbackCard(
                          tag: 'ERROR DE CONEXIÓN',
                          title: 'No se pudieron cargar los agentes.',
                          subtitle:
                              'Comprueba tu conexión e inténtalo de nuevo.',
                          actionLabel: 'REINTENTAR',
                          onAction: _provider.retry,
                        ),
                      );
                    }
                    final agents = _provider.agents;
                    if (agents.isEmpty) {
                      return const Align(
                        alignment: Alignment.topCenter,
                        child: StateFeedbackCard(
                          tag: 'SIN RESULTADOS',
                          title: 'No se encontraron agentes.',
                          subtitle:
                              'No hay agentes disponibles en este momento.',
                        ),
                      );
                    }
                    final visibleAgents = _filterAgents(agents);
                    if (visibleAgents.isEmpty) {
                      return const Align(
                        alignment: Alignment.topCenter,
                        child: StateFeedbackCard(
                          tag: 'SIN RESULTADOS',
                          title: 'No se encontraron agentes.',
                          subtitle:
                              'Intenta con otro nombre o limpia la búsqueda.',
                        ),
                      );
                    }
                    return GridView.builder(
                      itemCount: visibleAgents.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 10,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.9,
                          ),
                      itemBuilder: (context, index) {
                        final agent = visibleAgents[index];
                        return AgentCard(
                          agent: agent,
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute<void>(
                                builder: (_) => AgentDetailScreen(agent: agent),
                              ),
                            );
                          },
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
