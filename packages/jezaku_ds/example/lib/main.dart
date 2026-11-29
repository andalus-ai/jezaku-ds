import 'package:material_ui/material_ui.dart';
import 'package:jezaku_ds/jezaku_ds.dart';

void main() {
  runApp(const JzShowcaseApp());
}

class JzShowcaseApp extends StatefulWidget {
  const JzShowcaseApp({super.key});

  @override
  State<JzShowcaseApp> createState() => _JzShowcaseAppState();
}

class _JzShowcaseAppState extends State<JzShowcaseApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _toggleTheme(bool isDark) {
    setState(() => _themeMode = isDark ? ThemeMode.dark : ThemeMode.light);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'JzDS Showcase',
      theme: JzTheme.light(),
      darkTheme: JzTheme.dark(),
      themeMode: _themeMode,
      home: JzShowcasePage(
        isDark: _themeMode == ThemeMode.dark,
        onThemeChanged: _toggleTheme,
      ),
    );
  }
}

class JzShowcasePage extends StatelessWidget {
  const JzShowcasePage({
    required this.isDark,
    required this.onThemeChanged,
    super.key,
  });

  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.widgets_outlined),
            SizedBox(width: 10),
            Text('JzDS Showcase'),
          ],
        ),
        actions: [
          const Text('Dark'),
          Switch(
            value: isDark,
            onChanged: onThemeChanged,
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final horizontalPadding = constraints.maxWidth >= 900 ? 48.0 : 20.0;
          return ListView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: JzSpacing.xl,
            ),
            children: [
              _HeroPanel(isDark: isDark),
              const SizedBox(height: JzSpacing.xxl),
              _Section(
                title: 'Buttons',
                description: 'Semantic variants, sizes, loading and disabled states.',
                child: Wrap(
                  spacing: JzSpacing.md,
                  runSpacing: JzSpacing.md,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    JzButton(
                      label: 'Primary action',
                      onPressed: () => _showMessage(context, 'Primary action'),
                    ),
                    JzButton(
                      label: 'Secondary',
                      variant: JzButtonVariant.secondary,
                      onPressed: () => _showMessage(context, 'Secondary action'),
                    ),
                    JzButton(
                      label: 'Outline',
                      variant: JzButtonVariant.outline,
                      onPressed: () => _showMessage(context, 'Outline action'),
                    ),
                    JzButton(
                      label: 'Text button',
                      variant: JzButtonVariant.text,
                      onPressed: () => _showMessage(context, 'Text action'),
                    ),
                    JzButton(
                      label: 'Delete',
                      variant: JzButtonVariant.destructive,
                      onPressed: () => _showMessage(context, 'Destructive action'),
                    ),
                    const JzButton(label: 'Loading', onPressed: null, isLoading: true),
                    const JzButton(label: 'Disabled', onPressed: null),
                  ],
                ),
              ),
              const SizedBox(height: JzSpacing.xl),
              _Section(
                title: 'Status badges',
                description: 'Status always includes a readable label; color is supplementary.',
                child: const Wrap(
                  spacing: JzSpacing.sm,
                  runSpacing: JzSpacing.sm,
                  children: [
                    JzBadge(label: 'Draft'),
                    JzBadge(label: 'Published', variant: JzBadgeVariant.success),
                    JzBadge(label: 'Pending review', variant: JzBadgeVariant.warning),
                    JzBadge(label: 'Blocked', variant: JzBadgeVariant.danger),
                    JzBadge(label: 'Information', variant: JzBadgeVariant.info),
                  ],
                ),
              ),
              const SizedBox(height: JzSpacing.xl),
              _Section(
                title: 'Cards and surfaces',
                description: 'Composed surfaces that inherit the active theme.',
                child: Wrap(
                  spacing: JzSpacing.lg,
                  runSpacing: JzSpacing.lg,
                  children: [
                    SizedBox(
                      width: 280,
                      child: JzCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const JzBadge(
                              label: 'Nearby',
                              variant: JzBadgeVariant.info,
                            ),
                            const SizedBox(height: JzSpacing.md),
                            Text('Community library', style: theme.textTheme.titleMedium),
                            const SizedBox(height: JzSpacing.xs),
                            Text(
                              'A sample content card with a concise description.',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                            const SizedBox(height: JzSpacing.lg),
                            JzButton(
                              label: 'View details',
                              variant: JzButtonVariant.outline,
                              expand: true,
                              onPressed: () => _showMessage(context, 'View details'),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 280,
                      child: JzCard(
                        onTap: () => _showMessage(context, 'Card tapped'),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.place_outlined, size: 30),
                            SizedBox(height: JzSpacing.md),
                            Text('Interactive card'),
                            SizedBox(height: JzSpacing.xs),
                            Text('Tap anywhere on this surface.'),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: JzSpacing.xl),
              const _Section(
                title: 'Text input',
                description: 'Label, hint, helper, validation and icon slots.',
                child: _InputDemo(),
              ),
              const SizedBox(height: JzSpacing.xl),
              _Section(
                title: 'Empty state',
                description: 'A reusable starting point for empty collections and search results.',
                child: JzCard(
                  child: SizedBox(
                    height: 260,
                    child: JzEmptyState(
                      title: 'No saved places yet',
                      description: 'Save places that matter and they will appear here.',
                      action: JzButton(
                        label: 'Explore places',
                        onPressed: () => _showMessage(context, 'Explore places'),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: JzSpacing.xxl),
              Text(
                'JzDS · Jezaku Design System · 0.1.0',
                textAlign: TextAlign.center,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: JzSpacing.xl),
            ],
          );
        },
      ),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

class _HeroPanel extends StatelessWidget {
  const _HeroPanel({required this.isDark});

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      padding: const EdgeInsets.all(JzSpacing.xxl),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(JzRadius.xl),
        gradient: LinearGradient(
          colors: [colors.primaryContainer, colors.surfaceContainerHighest],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        runSpacing: JzSpacing.lg,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const JzBadge(label: 'DESIGN SYSTEM'),
                const SizedBox(height: JzSpacing.lg),
                Text('Build consistent experiences.', style: theme.textTheme.headlineMedium),
                const SizedBox(height: JzSpacing.sm),
                Text(
                  'A shared foundation for Jezaku mobile, admin, and future applications.',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.dashboard_customize_outlined,
            size: 76,
            color: colors.primary,
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.description,
    required this.child,
  });

  final String title;
  final String description;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.titleLarge),
        const SizedBox(height: JzSpacing.xs),
        Text(
          description,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: JzSpacing.lg),
        child,
      ],
    );
  }
}

class _InputDemo extends StatefulWidget {
  const _InputDemo();

  @override
  State<_InputDemo> createState() => _InputDemoState();
}

class _InputDemoState extends State<_InputDemo> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 520),
      child: Column(
        children: [
          JzTextField(
            controller: _controller,
            label: 'Place name',
            hint: 'e.g. City library',
            helperText: 'This is a live example input.',
            prefix: const Icon(Icons.place_outlined),
            suffix: IconButton(
              tooltip: 'Clear',
              onPressed: () {
                _controller.clear();
                setState(() {});
              },
              icon: const Icon(Icons.close),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: JzSpacing.sm),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              _controller.text.isEmpty
                  ? 'Type to preview your input.'
                  : 'Preview: ${_controller.text}',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
