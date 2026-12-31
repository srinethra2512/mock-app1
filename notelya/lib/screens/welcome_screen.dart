import 'package:flutter/material.dart';

import '../widgets/notelya_logo.dart';
import 'main_shell.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 900));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _slide = Tween<Offset>(begin: const Offset(0, 0.06), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [colorScheme.primary.withOpacity(0.10), theme.scaffoldBackgroundColor, const Color(0xFFF6E7D8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                child: FadeTransition(
                  opacity: _fade,
                  child: SlideTransition(
                    position: _slide,
                    child: SingleChildScrollView(
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: MediaQuery.of(context).size.height - 80),
                        child: IntrinsicHeight(
                          child: Column(
                      children: [
                        const SizedBox(height: 12),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.75),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.4)),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.school_outlined, size: 16, color: colorScheme.primary),
                                const SizedBox(width: 6),
                                Text('Made for students', style: theme.textTheme.labelMedium?.copyWith(color: colorScheme.onSurface, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                        ),
                        const Spacer(),
                        const NotelyaLogo(size: 96),
                        const SizedBox(height: 28),
                        Text('Notelya', style: theme.textTheme.headlineMedium?.copyWith(fontSize: 40, fontWeight: FontWeight.w800, color: colorScheme.onSurface, letterSpacing: -0.8)),
                        const SizedBox(height: 10),
                        Text('Explore Indian Culture & Heritage', textAlign: TextAlign.center, style: theme.textTheme.titleMedium?.copyWith(color: colorScheme.primary, fontWeight: FontWeight.w700)),
                        const SizedBox(height: 18),
                        Text(
                          'Your friendly learning companion to discover India\'s monuments, festivals, art, food, traditions, and languages — all in one beautiful place.',
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyLarge?.copyWith(color: colorScheme.onSurfaceVariant, height: 1.6),
                        ),
                        const SizedBox(height: 28),
                        Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          alignment: WrapAlignment.center,
                          children: const [
                            _FeaturePill(icon: Icons.celebration_outlined, label: 'Festivals'),
                            _FeaturePill(icon: Icons.palette_outlined, label: 'Art'),
                            _FeaturePill(icon: Icons.music_note_outlined, label: 'Music'),
                            _FeaturePill(icon: Icons.restaurant_outlined, label: 'Food'),
                          ],
                        ),
                        const Spacer(),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: FilledButton(
                            onPressed: () {
                              Navigator.of(context).pushReplacement(
                                PageRouteBuilder<void>(
                                  pageBuilder: (context, animation, secondaryAnimation) => const MainShell(),
                                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                                    return FadeTransition(opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut), child: child);
                                  },
                                  transitionDuration: const Duration(milliseconds: 450),
                                ),
                              );
                            },
                            style: FilledButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)), textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                            child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Start Exploring'), SizedBox(width: 8), Icon(Icons.arrow_forward_rounded, size: 20)]),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text('Learn. Discover. Celebrate India.', style: theme.textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant, fontWeight: FontWeight.w500)),
                        const SizedBox(height: 8),
                      ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _FeaturePill extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeaturePill({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(color: Colors.white.withOpacity(0.8), borderRadius: BorderRadius.circular(20), border: Border.all(color: colorScheme.outlineVariant.withOpacity(0.45))),
      child: Row(mainAxisSize: MainAxisSize.min, children: [Icon(icon, size: 16, color: colorScheme.primary), const SizedBox(width: 6), Text(label, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: colorScheme.onSurface))]),
    );
  }
}
