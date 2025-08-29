import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/enums.dart';
import '../../../../core/app_theme.dart';
import '../bloc/makeup_bloc.dart';
import '../widgets/beauty_background.dart';
import 'resultados_page.dart';

const _toneLabels = {
  SkinTone.muy_clara: 'Muy clara',
  SkinTone.clara: 'Clara',
  SkinTone.media: 'Media',
  SkinTone.oliva: 'Oliva',
  SkinTone.morena: 'Morena',
  SkinTone.muy_morena: 'Muy morena',
};
const _typeLabels = {
  SkinType.seca: 'Seca',
  SkinType.mixta: 'Mixta',
  SkinType.grasa: 'Grasa',
};

class SelectorPage extends StatefulWidget {
  const SelectorPage({super.key});
  @override
  State<SelectorPage> createState() => _SelectorPageState();
}

class _SelectorPageState extends State<SelectorPage> {
  SkinTone tone = SkinTone.media;
  SkinType type = SkinType.mixta;
  bool _busy = false;

  Future<void> _buscar(BuildContext context) async {
    if (_busy) return;
    setState(() => _busy = true);
    context.read<MakeupBloc>().add(BuscarRecs(tone, type));
    await Navigator.push(context, _slide(const ResultadosPage()));
    if (mounted) setState(() => _busy = false);
  }

  void _showToneHelp(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _ToneHelpSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BeautyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: const Text('Tu base ideal')),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            children: [
              const SizedBox(height: 8),
              Text(
                '¡Hola linda! 💕\nElige tu tono y tipo de piel',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                  fontWeight: FontWeight.w700, color: AppTheme.plum),
              ).animate().fadeIn(duration: 500.ms, delay: 150.ms),
              const SizedBox(height: 20),

              _Section(
                title: 'Tono de piel',
                child: Wrap(
                  spacing: 10, runSpacing: 10,
                  children: SkinTone.values.map((t) {
                    final selected = t == tone;
                    return ChoiceChip(
                      label: Text(_toneLabels[t]!, style: TextStyle(
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500)),
                      selected: selected,
                      onSelected: (_) => setState(() => tone = t),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 14),
              _Section(
                title: 'Tipo de piel',
                child: Wrap(
                  spacing: 10, runSpacing: 10,
                  children: SkinType.values.map((t) {
                    final selected = t == type;
                    return ChoiceChip(
                      label: Text(_typeLabels[t]!, style: TextStyle(
                        fontWeight: selected ? FontWeight.w700 : FontWeight.w500)),
                      selected: selected,
                      onSelected: (_) => setState(() => type = t),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 28),
              FilledButton.icon(
                icon: _busy
                    ? const SizedBox(
                        width: 18, height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.auto_awesome_rounded),
                label: Text(_busy ? 'Buscando...' : 'Ver recomendaciones'),
                onPressed: _busy ? null : () => _buscar(context),
              ).animate().fadeIn(duration: 500.ms, delay: 200.ms),
              const SizedBox(height: 12),
              Center(
                child: TextButton.icon(
                  onPressed: () => _showToneHelp(context),
                  icon: const Icon(Icons.help_outline_rounded),
                  label: const Text('¿Cómo elegir mi tono?'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget child;
  const _Section({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class _ToneHelpSheet extends StatelessWidget {
  const _ToneHelpSheet();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DraggableScrollableSheet(
      maxChildSize: 0.95,
      initialChildSize: 0.8,
      minChildSize: 0.5,
      builder: (_, controller) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          ),
          child: ListView(
            controller: controller,
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            children: [
              Center(
                child: Container(
                  width: 44, height: 5,
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: Colors.black12, borderRadius: BorderRadius.circular(12)),
                ),
              ),
              Text('Cómo elegir tu tono',
                textAlign: TextAlign.center,
                style: theme.textTheme.titleLarge!.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),

              _HelpCard(
                icon: Icons.spa_outlined,
                title: '1) Identifica tu subtono',
                bullets: const [
                  'Frío: venas azuladas/moradas, te favorece plata/rosa.',
                  'Cálido: venas verdosas, te favorece dorado/melocotón.',
                  'Neutro: mezcla de ambas; te van bien dorado y plata.',
                ],
              ),
              _HelpCard(
                icon: Icons.face_retouching_natural_outlined,
                title: '2) Prueba en mandíbula (no en la mano)',
                bullets: const [
                  'Dibuja 2–3 rayas al lado de la mandíbula y difumina.',
                  'El tono correcto “desaparece” entre rostro y cuello.',
                ],
              ),
              _HelpCard(
                icon: Icons.wb_sunny_outlined,
                title: '3) Revisa con luz natural',
                bullets: const [
                  'Sal a un lugar iluminado; evita luz amarilla intensa.',
                  'Observa si oxida (oscurece) tras 10–15 min.',
                ],
              ),
              _HelpCard(
                icon: Icons.tips_and_updates_outlined,
                title: 'Tips rápidos',
                bullets: const [
                  'Piel seca → acabados glow/satin; piel grasa → mate; mixta → natural.',
                  'Subtono frío → bases con matiz rosado; cálido → dorado/oliva; neutro → beige.',
                ],
              ),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.check_rounded),
                label: const Text('¡Listo, a elegir!'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _HelpCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<String> bullets;
  const _HelpCard({required this.icon, required this.title, required this.bullets});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(icon),
              const SizedBox(width: 8),
              Text(title, style: theme.textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w700)),
            ]),
            const SizedBox(height: 10),
            ...bullets.map((b) => Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('•  '),
                  Expanded(child: Text(b)),
                ],
              ),
            )),
          ],
        ),
      ),
    );
  }
}

Route _slide(Widget page) => PageRouteBuilder(
  pageBuilder: (_, __, ___) => page,
  transitionsBuilder: (_, anim, __, child) {
    final o = Tween(begin: const Offset(0, .06), end: Offset.zero)
        .chain(CurveTween(curve: Curves.easeOutCubic)).animate(anim);
    return FadeTransition(opacity: anim, child: SlideTransition(position: o, child: child));
  },
);
