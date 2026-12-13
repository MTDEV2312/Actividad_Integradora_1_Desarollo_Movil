# ValorantDex

Aplicación móvil desarrollada en **Flutter** que funciona como enciclopedia táctica de agentes de **VALORANT**, conectada en tiempo real a la API pública **Valorant-API** y diseñada siguiendo la identidad visual definida en Figma.

## Getting Started

---

## Tabla de contenidos

- [ValorantDex](#valorantdex)
  - [Getting Started](#getting-started)
  - [Tabla de contenidos](#tabla-de-contenidos)
  - [1. Nombre y descripción](#1-nombre-y-descripción)
    - [Alcance del proyecto](#alcance-del-proyecto)
  - [2. Capturas de las pantallas principales](#2-capturas-de-las-pantallas-principales)
  - [3. Funcionalidades](#3-funcionalidades)
    - [Recorrido por pantallas](#recorrido-por-pantallas)
    - [Cumplimiento de requisitos técnicos](#cumplimiento-de-requisitos-técnicos)
  - [5. Tecnologías, arquitectura y paquetes](#5-tecnologías-arquitectura-y-paquetes)
    - [Stack técnico](#stack-técnico)
    - [Dependencias (`pubspec.yaml`)](#dependencias-pubspecyaml)
    - [Identidad visual (Tokens de color y tipografías)](#identidad-visual-tokens-de-color-y-tipografías)
    - [Consumo de Valorant-API](#consumo-de-valorant-api)
    - [Estructura del proyecto](#estructura-del-proyecto)
  - [6. Instrucciones de instalación, ejecución y pruebas](#6-instrucciones-de-instalación-ejecución-y-pruebas)
    - [Prerrequisitos](#prerrequisitos)
    - [Pasos de instalación y ejecución](#pasos-de-instalación-y-ejecución)
    - [Verificación y pruebas automatizadas](#verificación-y-pruebas-automatizadas)
  - [7. Investigación técnica: Tema claro y oscuro persistente en Flutter](#7-investigación-técnica-tema-claro-y-oscuro-persistente-en-flutter)
    - [7.1. ¿Qué problema resuelve la gestión de temas?](#71-qué-problema-resuelve-la-gestión-de-temas)
    - [7.2. ¿Qué es `ThemeData`?](#72-qué-es-themedata)
    - [7.3. ¿Qué es `ThemeMode`?](#73-qué-es-thememode)
    - [7.4. ¿Cómo funciona el cambio global de tema?](#74-cómo-funciona-el-cambio-global-de-tema)
    - [7.5. ¿Cómo se utiliza `shared_preferences`?](#75-cómo-se-utiliza-shared_preferences)
    - [7.6. ¿Cómo se recupera la preferencia al iniciar?](#76-cómo-se-recupera-la-preferencia-al-iniciar)
    - [7.7. ¿Cómo se aplicó la solución en ValorantDex?](#77-cómo-se-aplicó-la-solución-en-valorantdex)
    - [7.8. Dificultades reales encontradas durante la implementación](#78-dificultades-reales-encontradas-durante-la-implementación)
    - [7.9. Fuentes consultadas (APA)](#79-fuentes-consultadas-apa)
  - [8. Colaboración y Pull Requests recibidos](#8-colaboración-y-pull-requests-recibidos)
  - [9. Uso de Inteligencia Artificial](#9-uso-de-inteligencia-artificial)

---

## 1. Nombre y descripción

**ValorantDex** es una aplicación móvil de consulta diseñada bajo una estética táctica oscura inspirada en VALORANT. Permite explorar todos los agentes jugables obtenidos desde **Valorant-API** en español (`es-MX`), filtrarlos por rol táctico, realizar búsquedas validadas por nombre, consultar sus habilidades y guardar agentes favoritos con persistencia local en el dispositivo, además de alternar globalmente entre tema oscuro y claro.

### Alcance del proyecto

| Incluido en ValorantDex | Fuera de alcance |
| --- | --- |
| Catálogo dinámico conectado a Valorant-API (`es-MX`) | Inicio de sesión o cuentas de Riot Games |
| Búsqueda validada por nombre y filtro por rol táctico | Estadísticas competitivas o historial de partidas |
| Detalle completo del agente, rol y habilidades | Backend propio o base de datos remota |
| Favoritos persistentes y tema claro/oscuro persistente | Sistemas de pago, chat o endpoints con API Key |

---

## 2. Capturas de las pantallas principales

Espacios reservados para las capturas de las pantallas principales (**Inicio**, **Agentes** y **Detalle**):

| Inicio | Agentes | Detalle |
| :---: | :---: | :---: |
| <img width="397" height="837" alt="Pantalla_Inicio" src="https://github.com/user-attachments/assets/db4e6aca-8870-400c-9f26-ca1e698c637d" />| <img width="400" height="837" alt="Pantalla_Agentes" src="https://github.com/user-attachments/assets/85133771-cf17-4233-81ae-8fd4fc307afa" />| <img width="405" height="847" alt="Pantalla_Detalles" src="https://github.com/user-attachments/assets/6dda9c4f-54a1-4663-8ea3-9de414035570" />|


## 3. Funcionalidades

### Recorrido por pantallas

1. **Inicio (`HomeScreen`)**
   - Encabezado de marca **VALORANTDEX** y presentación de la aplicación.
   - Tarjeta de **Agente destacado** obtenida dinámicamente de los agentes cargados en memoria, con acceso directo al detalle (`VER AGENTE`).
   - Accesos rápidos hacia **Agentes** (catálogo completo) y **Favoritos** (agentes guardados).
   - Sección horizontal de **Agentes populares** basada en datos reales de la API, con apertura directa de su detalle.

2. **Agentes / Catálogo (`CatalogScreen`)**
   - Listado dinámico en grilla de 2 columnas (`GridView.builder`) usando tarjetas reutilizables (`AgentCard`) con retrato, nombre y rol.
   - **Buscador con validación (`AgentSearchBar`)**: implementado con `Form`, `TextFormField`, `TextEditingController` y `validator`:
     - No permite enviar el formulario vacío.
     - Exige un mínimo de **2 caracteres** para ejecutar la búsqueda.
     - Permite limpiar el campo para restablecer el catálogo completo.
   - **Filtros por rol (`RoleFilterBar`)**: chips para filtrar en memoria entre `Todos`, `Centinela`, `Controlador`, `Duelista` e `Iniciador`, combinables con el texto buscado.
   - **Estados de carga, error y vacío (`StateFeedbackCard`)**: distingue entre solicitud en curso (`CircularProgressIndicator`), error de conexión o HTTP con botón **REINTENTAR**, y búsqueda sin coincidencias.

3. **Detalle del agente (`AgentDetailScreen`)**
   - Retrato completo (`fullPortrait` con respaldo seguro a `displayIcon` o ícono táctico ante fallos de carga).
   - Nombre, etiqueta de rol con ícono y descripción general.
   - Botón interactivo para agregar o quitar de favoritos (`FavoriteToggleButton`), sincronizado globalmente con `FavoritesProvider`.
   - Sección de **Habilidades (`AbilityTile`)** mapeadas por tecla (`Q`, `E`, `C`, `X`, `PASIVA`), con manejo de pasivas sin ícono y renderizado estilizado de etiquetas RichText (`<whitebold>`, `<debuffred>`, `<teal>`) mediante `parseValorantRichText`.

4. **Favoritos (`FavoritesScreen`)**
   - Encabezado **TUS FAVORITOS** con contador de dos dígitos (`00`, `01`, `02`...).
   - Listado en orden de guardado usando tarjetas resumidas (`FavoriteAgentTile`) con acceso al detalle y botón directo para eliminar de favoritos.
   - Estado vacío informativo cuando no existen agentes guardados.

5. **Configuración (`SettingsScreen`)**
   - Tarjeta **APARIENCIA** con interruptor (`Switch`) conectado a `ThemeProvider` para cambiar globalmente entre tema oscuro y tema claro.
   - Tarjeta **ACERCA DE** con el nombre `ValorantDex`, descripción, atribución `Datos proporcionados por valorant-api.com` y `Versión 1.0.0`.
   - Tarjeta **PREFERENCIAS LOCALES** con acento `#35C99A` indicando la persistencia local de tema y favoritos.

### Cumplimiento de requisitos técnicos

| Requisito | Implementación en ValorantDex | Archivos principales |
| --- | --- | --- |
| **R1. Pantallas y navegación** | Shell con navegación inferior (`IndexedStack` de 4 pestañas) + `Navigator.push` hacia el detalle pasando el objeto `Agent`. | [main_shell_screen.dart](lib/screens/main_shell_screen.dart), [tactical_bottom_nav.dart](lib/widgets/tactical_bottom_nav.dart) |
| **R2. Consumo de API REST** | Servicio `ValorantApiService` independiente con `http`, `async/await`, `Future`, timeout de 12 s, validación HTTP 200 y excepciones controladas (`ValorantApiException`). | [valorant_api_service.dart](lib/services/valorant_api_service.dart) |
| **R3. Modelos de datos** | Clases `Agent`, `AgentRole` y `AgentAbility` con `fromJson`, null safety y respaldo ante propiedades nulas o ausentes. | [agent.dart](lib/models/agent.dart), [agent_role.dart](lib/models/agent_role.dart), [agent_ability.dart](lib/models/agent_ability.dart) |
| **R4. Listas dinámicas** | `GridView.builder` en Catálogo y `ListView.builder` en Favoritos y listas horizontales con tarjetas reutilizables. | [catalog_screen.dart](lib/screens/catalog_screen.dart), [agent_card.dart](lib/widgets/agent_card.dart) |
| **R5. Estados de carga y error** | Indicador de carga, mensaje descriptivo, botón de reintento, estado vacío y `errorBuilder` para imágenes fallidas. | [state_feedback_card.dart](lib/widgets/state_feedback_card.dart), [agents_provider.dart](lib/providers/agents_provider.dart) |
| **R6. Persistencia local** | `shared_preferences` para guardar lista deduplicada de UUID favoritos (`favorite_agent_uuids`) y modo oscuro (`is_dark_mode`). | [favorites_provider.dart](lib/providers/favorites_provider.dart), [theme_provider.dart](lib/providers/theme_provider.dart) |
| **R7. Formulario con validación** | Buscador con `Form`, `TextFormField`, `TextEditingController` y `validator` (campo no vacío y mínimo 2 caracteres) + limpieza y filtros por rol. | [agent_search_bar.dart](lib/widgets/agent_search_bar.dart), [role_filter_bar.dart](lib/widgets/role_filter_bar.dart) |
| **R8. Organización del código** | Separación por capas en `lib/{models,services,providers,screens,widgets,utils}`; todas las pantallas entre **49 y 240 líneas** (`< 250`) y `flutter analyze` limpio. | [main.dart](lib/main.dart), `lib/screens/*.dart` |

---

## 5. Tecnologías, arquitectura y paquetes

### Stack técnico

- **Flutter SDK:** `3.50.1` (canal `stable`)
- **Dart SDK:** `3.14.0` (`^3.14.0`)
- **API externa:** [Valorant-API](https://valorant-api.com/) ([Documentación](https://dash.valorant-api.com/))
- **Control de versiones:** Git y GitHub (Conventional Commits y Pull Requests)

### Dependencias (`pubspec.yaml`)

| Paquete | Versión | Propósito |
| --- | --- | --- |
| `material_ui` | `^1.1.0` | Componentes y sistema visual Material desacoplado utilizado en Flutter `3.50.1`. |
| `http` | `^1.6.0` | Cliente HTTP para consumir los endpoints REST de Valorant-API. |
| `provider` | `^6.1.5+1` | Gestión de estado compartido (`AgentsProvider`, `FavoritesProvider`, `ThemeProvider`). |
| `shared_preferences` | `^2.5.6` | Persistencia local clave-valor para favoritos y preferencia de tema. |
| `cupertino_icons` | `^1.0.8` | Conjunto base de íconos incluidos en la plantilla Flutter. |
| `flutter_lints` *(dev)* | `^6.0.0` | Reglas de análisis estático y estilo recomendadas para Dart/Flutter. |

### Identidad visual (Tokens de color y tipografías)

Las fuentes están integradas de forma local en `assets/fonts/` y configuradas en `pubspec.yaml`:
- **BarlowCondensed** (`SemiBold` 600, `Bold` 700): marca, encabezados y títulos tácticos.
- **Inter** (`Regular` 400, `SemiBold` 600): descripciones, etiquetas, filtros y controles.

| Token | Tema oscuro (predeterminado) | Tema claro | Uso principal |
| --- | --- | --- | --- |
| Acento (`primary`) | `#FF4655` | `#FF4655` | Botones principales, pestaña activa, favoritos y etiquetas clave |
| Fondo (`scaffoldBackgroundColor`) | `#0F1923` | `#F4F1EA` | Fondo principal de todas las pantallas |
| Superficie (`surface`) | `#1B2733` | `#FFFFFF` | Tarjetas principales, barra inferior y campos |
| Superficie elevada (`surfaceContainerHigh`) | `#263545` | `#E6E1D6` | Contenedores secundarios, chips inactivos y tarjetas internas |
| Texto principal (`onSurface`) | `#ECE8E1` | `#0F1923` | Títulos y nombres de agentes |
| Texto secundario (`onSurfaceVariant`) | `#A6B0BA` | `#53606E` | Descripciones, roles y subtítulos |
| Acento táctico (`tealAccent`) | `#35C99A` | `#35C99A` | Resaltado en habilidades (`<teal>`) y nota de persistencia |

### Consumo de Valorant-API

- **Endpoint consumido:** `GET https://valorant-api.com/v1/agents?language=es-MX&isPlayableCharacter=true`
- **Endpoint individual de referencia en la API:** `GET https://valorant-api.com/v1/agents/{uuid}?language=es-MX` *(el detalle recibe el modelo `Agent` ya cargado en `AgentsProvider` para evitar peticiones repetidas y mejorar la fluidez ante latencia de red)*.
- **Consideraciones reales del JSON manejadas en los modelos y UI:**
  - La API no devuelve un campo `origin` o región en `/v1/agents`, por lo que no se muestran datos ficticios en el detalle.
  - Algunas habilidades tienen `slot: "Passive"` con `displayIcon: null`; el modelo y `AbilityTile` aplican respaldos seguros sin romper el diseño.
  - Las descripciones de habilidades incluyen etiquetas RichText de Unreal Engine (`<whitebold>`, `<debuffred>`, `<teal>` cerradas con `</>`), interpretadas por `parseValorantRichText`.

### Estructura del proyecto

```text
valorant_dex/
├── assets/
│   └── fonts/                      # BarlowCondensed (600, 700) e Inter (400, 600)
├── lib/
│   ├── main.dart                   # Punto de entrada, MultiProvider y MaterialApp reactivo al tema
│   ├── models/
│   │   ├── agent.dart              # Modelo Agent con Agent.fromJson y null safety
│   │   ├── agent_ability.dart      # Modelo AgentAbility (slot, displayName, description, displayIcon)
│   │   └── agent_role.dart         # Modelo AgentRole (uuid, displayName, displayIcon)
│   ├── providers/
│   │   ├── agents_provider.dart    # Carga única en memoria, estados loading/error y retry()
│   │   ├── favorites_provider.dart # Gestión sin duplicados y persistencia de UUID favoritos
│   │   └── theme_provider.dart     # Gestión global de ThemeMode y persistencia en SharedPreferences
│   ├── screens/
│   │   ├── agent_detail_screen.dart # Detalle del agente y habilidades (221 líneas)
│   │   ├── catalog_screen.dart      # Catálogo con buscador y filtros por rol (240 líneas)
│   │   ├── favorites_screen.dart    # Lista de favoritos y estado vacío (183 líneas)
│   │   ├── home_screen.dart         # Inicio con destacado, accesos y populares (187 líneas)
│   │   ├── main_shell_screen.dart   # Contenedor principal con barra inferior (49 líneas)
│   │   └── settings_screen.dart     # Apariencia, Acerca de y Preferencias locales (224 líneas)
│   ├── services/
│   │   └── valorant_api_service.dart # Cliente HTTP, timeout de 12 s y validación JSON
│   ├── utils/
│   │   ├── app_theme.dart           # AppColors y ThemeData oscuro/claro
│   │   └── valorant_rich_text.dart  # Parser de etiquetas <whitebold>, <debuffred> y <teal>
│   └── widgets/
│       ├── ability_tile.dart        # Tarjeta de habilidad por tecla y descripción enriquecida
│       ├── agent_card.dart          # Tarjeta reutilizable de agente para la grilla
│       ├── agent_search_bar.dart    # Buscador con Form, TextFormField y validaciones
│       ├── favorite_agent_tile.dart # Fila compacta para la pantalla de favoritos
│       ├── favorite_toggle_button.dart # Botón reutilizable de favorito sincronizado
│       ├── featured_agent_card.dart # Tarjeta de agente destacado en Inicio
│       ├── home_section_cards.dart  # Accesos rápidos y tarjetas de agentes populares
│       ├── role_filter_bar.dart     # Barra horizontal de filtros por rol táctico
│       ├── state_feedback_card.dart # Estados visuales de carga, error/reintento y vacío
│       └── tactical_bottom_nav.dart # Barra inferior de 4 pestañas
└── test/                           # 15 archivos de prueba (35 tests unitarios y de widgets)
    ├── models/
    ├── providers/
    ├── screens/
    ├── services/
    ├── widgets/
    └── widget_test.dart
```

---

## 6. Instrucciones de instalación, ejecución y pruebas

### Prerrequisitos

- Flutter SDK `3.50.1` o compatible con Dart `^3.14.0`
- Android Studio / SDK de Android o dispositivo físico configurado (`flutter doctor` sin bloqueos)
- Conexión a internet para consultar `https://valorant-api.com/v1` al ejecutar la aplicación

### Pasos de instalación y ejecución

1. Clonar el repositorio:
   ```bash
   git clone https://github.com/MTDEV2312/Actividad_Integradora_1_Desarollo_Movil.git
   cd Actividad_Integradora_1_Desarollo_Movil
   ```
   *(Si ejecutas desde la carpeta del proyecto Flutter, ubícate donde reside `pubspec.yaml`.)*

2. Instalar las dependencias del proyecto:
   ```bash
   flutter pub get
   ```

3. Ejecutar la aplicación en un emulador o dispositivo conectado:
   ```bash
   flutter run
   ```

> **Nota técnica:** `shared_preferences` utiliza canales nativos de plataforma. Si compilas por primera vez o tras actualizar plugins nativos, detén la ejecución previa y realiza un arranque en frío con `flutter run` en lugar de usar solo Hot Reload o Hot Restart.

### Verificación y pruebas automatizadas

- Ejecutar toda la suite de pruebas (35 pruebas unitarias y de widgets):
  ```bash
  flutter test
  ```
- Ejecutar el analizador estático de código (`0` advertencias):
  ```bash
  flutter analyze
  ```

---

## 7. Investigación técnica: Tema claro y oscuro persistente en Flutter

### 7.1. ¿Qué problema resuelve la gestión de temas?

Sin una gestión centralizada de temas, cada pantalla y widget termina duplicando colores, tamaños de fuente y estilos visuales de forma aislada. Eso dificulta mantener coherencia de marca y vuelve costoso adaptar la interfaz a distintos modos visuales o preferencias de accesibilidad del usuario (como cambiar entre modo oscuro y modo claro). Centralizar los tokens visuales permite modificar la apariencia de toda la aplicación desde una única fuente de verdad.

### 7.2. ¿Qué es `ThemeData`?

`ThemeData` es la clase principal de Material en Flutter que encapsula la configuración visual completa de una aplicación o subárbol de widgets: esquema de colores (`ColorScheme`), color de fondo (`scaffoldBackgroundColor`), brillo (`Brightness.dark` / `Brightness.light`), tipografía base (`fontFamily`) y estilos predeterminados de componentes. Los widgets descendientes consultan estos valores dinámicamente con `Theme.of(context)`.

### 7.3. ¿Qué es `ThemeMode`?

`ThemeMode` es un enumerado de Flutter que indica a `MaterialApp` cuál tema debe aplicar en tiempo de ejecución:
- `ThemeMode.system`: sigue la configuración del sistema operativo.
- `ThemeMode.light`: fuerza el tema definido en `MaterialApp.theme`.
- `ThemeMode.dark`: fuerza el tema definido en `MaterialApp.darkTheme`.

En **ValorantDex** se utiliza `ThemeMode.dark` como valor inicial predeterminado y se alterna explícitamente entre `ThemeMode.dark` y `ThemeMode.light` desde Configuración.

### 7.4. ¿Cómo funciona el cambio global de tema?

En `MaterialApp` se registran ambos temas (`theme: AppTheme.lightTheme` y `darkTheme: AppTheme.darkTheme`) junto con `themeMode`. Cuando un gestor de estado como `Provider` (`ChangeNotifierProvider<ThemeProvider>` + `Consumer<ThemeProvider>`) actualiza `themeMode` y ejecuta `notifyListeners()`, `MaterialApp` reconstruye el árbol de herencia `Theme` en toda la aplicación. Todos los widgets que leen `Theme.of(context).colorScheme` y `Theme.of(context).scaffoldBackgroundColor` se actualizan de forma inmediata y uniforme sin reiniciar la app.

### 7.5. ¿Cómo se utiliza `shared_preferences`?

`shared_preferences` envuelve el almacenamiento persistente ligero nativo de cada plataforma (`SharedPreferences` en Android, `NSUserDefaults` en iOS). Al tratarse de una operación de entrada/salida asíncrona, se obtiene una instancia con `await SharedPreferences.getInstance()` y se leen o escriben pares clave-valor simples mediante métodos tipados como `getBool(key)` y `setBool(key, value)`. En este proyecto se almacena el booleano bajo la clave `'is_dark_mode'`.

### 7.6. ¿Cómo se recupera la preferencia al iniciar?

Al construir `ValorantDexApp` en `lib/main.dart`, el `MultiProvider` crea `ThemeProvider` e invoca inmediatamente `loadTheme()`:

```dart
ChangeNotifierProvider<ThemeProvider>(
  create: (_) => ThemeProvider()..loadTheme(),
),
```

Dentro de `loadTheme()`, se consulta `prefs.getBool('is_dark_mode') ?? true`. Si aún no existe un valor guardado (primer arranque), adopta `true` (`ThemeMode.dark`); si el usuario eligió tema claro anteriormente, restaura `ThemeMode.light` y notifica a `Consumer<ThemeProvider>` para aplicar el tema global al abrir la aplicación.

### 7.7. ¿Cómo se aplicó la solución en ValorantDex?

La arquitectura del tema se dividió en componentes con responsabilidad única:

1. **Tokens y definiciones de tema ([app_theme.dart](lib/utils/app_theme.dart)):** `AppColors` define la paleta oscura de Figma y su equivalente claro manteniendo `#FF4655` como acento de marca; `AppTheme.darkTheme` y `AppTheme.lightTheme` exponen sus respectivos `ThemeData`.
2. **Estado y persistencia ([theme_provider.dart](lib/providers/theme_provider.dart)):** `ThemeProvider` expone `themeMode`, `isDarkMode`, `loadTheme()` y `setDarkMode(bool)`, encapsulando el acceso a `SharedPreferences`.
3. **Aplicación global ([main.dart](lib/main.dart)):** `ValorantDexApp` envuelve `MaterialApp` en `Consumer<ThemeProvider>` para enlazar `theme`, `darkTheme` y `themeMode`.
4. **Control de usuario ([settings_screen.dart](lib/screens/settings_screen.dart)):** un `Switch` dentro de la tarjeta `APARIENCIA` invoca `themeProvider.setDarkMode`.
5. **Adaptación de pantallas y widgets:** todas las pantallas (`HomeScreen`, `CatalogScreen`, `AgentDetailScreen`, `FavoritesScreen`, `SettingsScreen`) y tarjetas leen `Theme.of(context).colorScheme` (`surface`, `surfaceContainerHigh`, `primary`, `onSurface`, `onSurfaceVariant`) en lugar de colores fijos, verificando ambos modos en `test/providers/theme_provider_test.dart`, `test/screens/settings_screen_test.dart` y `test/screens/main_shell_screen_test.dart`.

### 7.8. Dificultades reales encontradas durante la implementación

1. **`MissingPluginException` en tiempo de ejecución:** al probar la persistencia después de añadir `shared_preferences` usando únicamente Hot Reload/Restart, la app lanzó `MissingPluginException(No implementation found for method getAll on channel plugins.flutter.io/shared_preferences)` al inicializar `FavoritesProvider`. Se verificó que `SharedPreferencesPlugin` sí estaba registrado en `GeneratedPluginRegistrant.java`, confirmando que la causa era no haber recompilado el binario nativo; detener la sesión y ejecutar una compilación completa en frío (`flutter run`) resolvió el error.
2. **Advertencia de enlaces simbólicos en Windows:** al instalar `shared_preferences: ^2.5.6`, Flutter mostró una advertencia por permisos de symlinks para compilación de escritorio en Windows sin Modo Desarrollador. No afectó la compilación móvil en Android ni las pruebas automatizadas mediante `SharedPreferences.setMockInitialValues`.
3. **Colores codificados en widgets iniciales:** Al Inicio varios componentes usaban directamente constantes oscuras como `AppColors.surface` o `AppColors.lightText`. Al incorporar `lightTheme`, fue necesario migrar sistemáticamente las vistas y widgets a tokens semánticos de `Theme.of(context).colorScheme` y verificar contraste legible en ambos temas.

### 7.9. Fuentes consultadas (APA)

- Flutter Team. (s. f.). *Use themes to share colors and font styles*. Flutter Documentation. https://docs.flutter.dev/cookbook/design/themes
- Flutter Team. (s. f.). *ThemeMode enum - material library*. Flutter API Documentation. https://api.flutter.dev/flutter/material/ThemeMode.html
- Flutter Team. (s. f.). *shared_preferences package*. pub.dev. https://pub.dev/packages/shared_preferences
- Rousselet, R. (s. f.). *provider package*. pub.dev. https://pub.dev/packages/provider

---

## 8. Colaboración y Pull Requests recibidos

| Colaborador (GitHub) | Pull Request | Cambios realizados |
| --- | --- | --- |
| [DRomero002](https://github.com/DRomero002) | | |
| [eduargomez1289-ui](https://github.com/eduargomez1289-ui) | [#3](https://github.com/MTDEV2312/Actividad_Integradora_1_Desarollo_Movil/pull/3) | Mejoras de accesibilidad: etiquetas `Semantics` en `AgentCard`, `FavoriteToggleButton`, `RoleFilterBar` y `TacticalBottomNav`; altura táctil mínima de 48 px y `Tooltip` en el botón de favoritos; mayor legibilidad en filtros y barra inferior; y 3 pruebas de accesibilidad en `test/widgets/accessibility_test.dart`. |
| [mmalesecotec](https://github.com/mmalesecotec) | | |


---

## 9. Uso de Inteligencia Artificial

En concordancia con las pautas de la asignatura, la Inteligencia Artificial se utilizó como herramienta de apoyo, manteniendo en todo momento el criterio y validación sobre la arquitectura, el código generado y las pruebas en dispositivo.

Principales áreas de apoyo:
- Estructuración del proyecto y diseño.
- Explicación de conceptos de arquitectura en Flutter (`Provider`, `ThemeData`, `ThemeMode`, `IndexedStack`, `Navigator` y persistencia asíncrona con `shared_preferences`).
- Diagnóstico de incidencias reales encontradas durante el desarrollo, como el análisis de etiquetas RichText devueltas por Valorant-API (`<whitebold>`, `<debuffred>`, `<teal>`) y el diagnóstico de `MissingPluginException` tras añadir dependencias nativas.
- Redacción de pruebas automatizadas en `test/` y organización de la documentación técnica del proyecto.
