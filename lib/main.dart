import 'package:flutter/material.dart';

const _studentName = 'Diego';
const _paper = Color(0xFFF7F6F1);
const _ink = Color(0xFF1C1E1A);
const _muted = Color(0xFF555750);
const _border = Color(0xFFE6E3DA);
const _accent = Color(0xFFFFA36D);

void main() => runApp(const ScrumApp());

class ScrumApp extends StatelessWidget {
  const ScrumApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Scrum en práctica',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _accent),
        scaffoldBackgroundColor: _paper,
      ),
      home: const _ScrumScreen(),
    );
  }
}

class _ScrumScreen extends StatelessWidget {
  const _ScrumScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final gutter = constraints.maxWidth >= 600 ? 32.0 : 16.0;

            return SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(gutter, 18, gutter, 32),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1040),
                  child: LayoutBuilder(
                    builder: (context, content) {
                      final wide = content.maxWidth >= 720;

                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const _Header(),
                          const SizedBox(height: 20),
                          _SprintHero(wide: wide, width: content.maxWidth),
                          const SizedBox(height: 26),
                          const _SectionTitle('Equipo Scrum'),
                          const SizedBox(height: 10),
                          _RoleCards(wide: wide),
                          const SizedBox(height: 24),
                          const _SectionTitle('Dentro de un sprint'),
                          const SizedBox(height: 10),
                          _SprintEvents(wide: wide),
                        ],
                      );
                    },
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const _IconTile(
          icon: Icons.view_kanban_outlined,
          background: _ink,
          foreground: _accent,
        ),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            'Desarrollo Móvil Integral',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: _ink,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.fromLTRB(5, 5, 11, 5),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: _border),
            borderRadius: BorderRadius.circular(24),
          ),
          child: const Row(
            children: [
              ExcludeSemantics(
                child: CircleAvatar(
                  radius: 12,
                  backgroundColor: Color(0xFFFFE7D8),
                  foregroundColor: _ink,
                  child: Text(
                    'D',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              SizedBox(width: 7),
              Text(
                _studentName,
                style: TextStyle(fontWeight: FontWeight.w700, color: _ink),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SprintHero extends StatelessWidget {
  const _SprintHero({required this.wide, required this.width});

  final bool wide;
  final double width;

  void _showMessage(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierLabel: 'Cerrar mensaje',
      builder: (context) => AlertDialog(
        scrollable: true,
        backgroundColor: _paper,
        icon: const Icon(Icons.task_alt, color: Color(0xFF336044), size: 36),
        title: const Text('¡Sprint completado, $_studentName!'),
        content: const Text(
          'El equipo revisó la pantalla de Flutter, comprobó que el botón '
          'muestra el mensaje y acordó una mejora de accesibilidad para el próximo sprint.',
        ),
        actions: [
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: _ink,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cerrar'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final introduction = Padding(
      padding: EdgeInsets.all(wide ? 36 : 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text.rich(
              const TextSpan(
                text: 'Scrum\n',
                children: [
                  TextSpan(
                    text: 'en práctica',
                    style: TextStyle(color: _accent),
                  ),
                ],
              ),
              style: TextStyle(
                color: Colors.white,
                fontSize: wide ? 60 : 44,
                fontWeight: FontWeight.w800,
                height: 1,
                letterSpacing: wide ? -2.6 : -1.8,
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Cómo un equipo lleva una pantalla móvil de la idea a una versión funcional.',
            style: TextStyle(
              color: Color(0xFFE0DED5),
              fontSize: 16,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: _accent,
              foregroundColor: _ink,
              minimumSize: const Size(0, 48),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              textStyle: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
              ),
            ),
            onPressed: () => _showMessage(context),
            icon: const Icon(Icons.chat_bubble_outline_rounded, size: 19),
            label: const Text('Ver mensaje'),
          ),
        ],
      ),
    );

    final image = Image.asset(
      'assets/tablero-sprint.jpg',
      fit: BoxFit.cover,
      semanticLabel:
          'Tablero de sprint con tarjetas de trabajo en tres columnas',
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: ColoredBox(
        color: _ink,
        child: wide
            ? Stack(
                children: [
                  Positioned.fill(
                    left: width * 0.46,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        image,
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [_ink, Color(0x001C1E1A)],
                              stops: [0, 0.22],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  FractionallySizedBox(
                    widthFactor: 0.46,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 330),
                      child: introduction,
                    ),
                  ),
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  introduction,
                  AspectRatio(aspectRatio: 1.95, child: image),
                ],
              ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      child: Text(
        label,
        style: const TextStyle(
          color: _ink,
          fontSize: 24,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.5,
        ),
      ),
    );
  }
}

class _RoleCards extends StatelessWidget {
  const _RoleCards({required this.wide});

  final bool wide;

  static const _roles = [
    (
      title: 'Product Owner',
      description: 'Define el objetivo del producto y prioriza el trabajo de mayor valor.',
      icon: Icons.flag_outlined,
      background: Color(0xFFFFE7D8),
      foreground: Color(0xFF833C19),
    ),
    (
      title: 'Scrum Master',
      description: 'Ayuda al equipo a aplicar Scrum y a resolver los obstáculos que lo frenan.',
      icon: Icons.groups_outlined,
      background: Color(0xFFE3EEE2),
      foreground: Color(0xFF30583E),
    ),
    (
      title: 'Developers',
      description: 'Organizan el trabajo, construyen la pantalla y prueban que funcione.',
      icon: Icons.code_rounded,
      background: Color(0xFFEFEBFC),
      foreground: Color(0xFF604995),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _CardGrid(
      wide: wide,
      children: [
        for (final role in _roles)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _IconTile(
                icon: role.icon,
                background: role.background,
                foreground: role.foreground,
              ),
              const SizedBox(width: 11),
              Expanded(
                child: _CardText(
                  title: role.title,
                  description: role.description,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _SprintEvents extends StatelessWidget {
  const _SprintEvents({required this.wide});

  final bool wide;

  static const _events = [
    (
      title: 'Planificación',
      description: 'El equipo fija el objetivo y selecciona el trabajo.',
    ),
    (
      title: 'Scrum Diario',
      description: 'Los Developers revisan su avance y ajustan el plan.',
    ),
    (
      title: 'Revisión',
      description: 'El equipo prueba la pantalla con las partes interesadas y recibe sus comentarios.',
    ),
    (
      title: 'Retrospectiva',
      description: 'El equipo acuerda cómo mejorar su forma de trabajar.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return _CardGrid(
      wide: wide,
      children: [
        for (final (index, event) in _events.indexed)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 13,
                foregroundColor: const Color(0xFF833C19),
                backgroundColor: const Color(0xFFFFE7D8),
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _CardText(
                  title: event.title,
                  description: event.description,
                ),
              ),
            ],
          ),
      ],
    );
  }
}

class _CardGrid extends StatelessWidget {
  const _CardGrid({required this.wide, required this.children});

  final bool wide;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    const gap = 10.0;
    final cards = [
      for (final child in children)
        DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: _border),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Padding(padding: const EdgeInsets.all(14), child: child),
        ),
    ];

    if (!wide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: gap,
        children: cards,
      );
    }

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: gap,
        children: [for (final card in cards) Expanded(child: card)],
      ),
    );
  }
}

class _CardText extends StatelessWidget {
  const _CardText({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: _ink,
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          description,
          style: const TextStyle(color: _muted, fontSize: 14, height: 1.4),
        ),
      ],
    );
  }
}

class _IconTile extends StatelessWidget {
  const _IconTile({
    required this.icon,
    required this.background,
    required this.foreground,
  });

  final IconData icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(11),
      ),
      child: SizedBox.square(
        dimension: 39,
        child: Icon(icon, size: 21, color: foreground),
      ),
    );
  }
}
