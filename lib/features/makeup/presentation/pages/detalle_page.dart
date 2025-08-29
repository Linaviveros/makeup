import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/app_theme.dart';
import '../widgets/beauty_background.dart';
import 'selector_page.dart';

import '../../domain/entities/base_product.dart';
import '../../domain/entities/review.dart';
import '../bloc/makeup_bloc.dart';

class DetallePage extends StatefulWidget {
  final BaseProduct product;
  const DetallePage({super.key, required this.product});

  @override
  State<DetallePage> createState() => _DetallePageState();
}

class _DetallePageState extends State<DetallePage> {
  final _name = TextEditingController();
  final _comment = TextEditingController();
  int _stars = 5;

  @override
  void initState() {
    super.initState();
    context.read<MakeupBloc>().add(CargarResenas(widget.product.id));
  }

  @override
  void dispose() {
    _name.dispose();
    _comment.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.product;

    return BeautyBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('${p.brand} – ${p.name}'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded),
            onPressed: () => Navigator.pop(context),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const SelectorPage()), (r) => false),
              child: const Text('Volver al inicio'),
            )
          ],
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            // Card de información del producto
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${p.brand} – ${p.name}',
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w700,
                        )),
                    const SizedBox(height: 8),
                    Text('Acabado: ${p.finish} • Cobertura: ${p.coverage}',
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Card de reseñas existentes
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Reseñas',
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w700,
                        )),
                    const SizedBox(height: 8),
                    BlocBuilder<MakeupBloc, MakeupState>(
                      builder: (context, state) {
                        if (state is MakeupResenasCargadas) {
                          if (state.reviews.isEmpty) {
                            return const Padding(
                              padding: EdgeInsets.symmetric(vertical: 8),
                              child: Text('Sé la primera persona en reseñar.'),
                            );
                          }
                          return Column(
                            children: state.reviews.map((r) {
                              return Container(
                                margin: const EdgeInsets.only(bottom: 8),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(vertical: 4, horizontal: 0),
                                  leading: _Stars(stars: r.stars),
                                  title: Text(r.userName, style: const TextStyle(fontWeight: FontWeight.w600)),
                                  subtitle: Text(r.comment),
                                ),
                              );
                            }).toList(),
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // Card para nueva reseña
            Card(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Deja tu reseña',
                        style: Theme.of(context).textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w700,
                        )),
                    const SizedBox(height: 12),
                    TextField(
                      controller: _name,
                      decoration: const InputDecoration(
                        labelText: 'Tu nombre',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _comment,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Comentario',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Text('Estrellas: '),
                        const SizedBox(width: 8),
                        DropdownButton<int>(
                          value: _stars,
                          items: [1, 2, 3, 4, 5]
                              .map((e) => DropdownMenuItem(value: e, child: Text('$e')))
                              .toList(),
                          onChanged: (v) => setState(() => _stars = v ?? 5),
                        ),
                        const Spacer(),
                        FilledButton.icon(
                          icon: const Icon(Icons.save_rounded),
                          onPressed: () {
                            if (_name.text.trim().isEmpty) return;
                            final r = Review(
                              productId: p.id,
                              userName: _name.text.trim(),
                              stars: _stars,
                              comment: _comment.text.trim(),
                              date: DateTime.now(),
                            );
                            context.read<MakeupBloc>().add(AgregarResena(r));
                            _name.clear();
                            _comment.clear();
                            context.read<MakeupBloc>().add(CargarResenas(p.id));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('¡Reseña guardada!')),
                            );
                          },
                          label: const Text('Guardar'),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Widget simple para mostrar estrellas con iconos
class _Stars extends StatelessWidget {
  final int stars;
  const _Stars({required this.stars});

  @override
  Widget build(BuildContext context) {
    final filled = List.generate(stars, (_) => const Icon(Icons.star_rounded, color: AppTheme.rose, size: 20));
    final empty = List.generate(5 - stars, (_) => const Icon(Icons.star_border_rounded, color: AppTheme.rose, size: 20));
    return Row(mainAxisSize: MainAxisSize.min, children: [...filled, ...empty]);
  }
}
