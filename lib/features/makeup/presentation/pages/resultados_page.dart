// lib/features/makeup/presentation/pages/resultados_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../core/app_theme.dart';
import '../../domain/entities/base_product.dart';
import '../bloc/makeup_bloc.dart';
import '../widgets/beauty_background.dart';
import 'selector_page.dart';
import 'detalle_page.dart';

class ResultadosPage extends StatefulWidget {
  const ResultadosPage({super.key});

  @override
  State<ResultadosPage> createState() => _ResultadosPageState();
}

class _ResultadosPageState extends State<ResultadosPage> {
  List<BaseProduct>? _cache; // ← cachea la última lista válida

  @override
  Widget build(BuildContext context) {
    return BeautyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: const Text('Recomendaciones'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => Navigator.pop(context), // vuelve a Selector o a donde corresponda
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const SelectorPage()), (r) => false),
              child: const Text('Volver al inicio'),
            )
          ],
        ),
        body: BlocBuilder<MakeupBloc, MakeupState>(
          builder: (context, state) {
            // Si recibimos resultados nuevos, refrescamos el cache
            if (state is MakeupResultados) {
              _cache = state.productos;
            }

            // Usamos la lista del estado si es Resultados; si no, usamos el cache
            final list = (state is MakeupResultados) ? state.productos : _cache;

            if (list == null) {
              // Aún no hay nada (primera carga sin resultados)
              return const Center(child: CircularProgressIndicator());
            }
            if (list.isEmpty) {
              return const Center(child: Text('No hay coincidencias 😿'));
            }

            return ListView.builder(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
              itemCount: list.length,
              itemBuilder: (_, i) {
                final p = list[i];
                return Card(
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    title: Text('${p.brand} – ${p.name}',
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text('Acabado: ${p.finish} • Cobertura: ${p.coverage}'),
                    ),
                    trailing: Wrap(spacing: 8, children: [
                      IconButton(
                        tooltip: 'Comprar',
                        icon: const Icon(Icons.shopping_bag_outlined),
                        onPressed: () async {
                          final uri = Uri.parse(p.url);
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri, mode: LaunchMode.externalApplication);
                          }
                        },
                      ),
                      IconButton(
                        tooltip: 'Detalles',
                        icon: const Icon(Icons.rate_review_outlined),
                        onPressed: () {
                          Navigator.push(_, _slide(DetallePage(product: p)));
                        },
                      ),
                    ]),
                  ),
                ).animate().fadeIn(duration: 300.ms).moveY(begin: 8, end: 0);
              },
            );
          },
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
