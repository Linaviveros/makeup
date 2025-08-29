import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/makeup/presentation/bloc/makeup_bloc.dart';
import 'features/makeup/domain/usecases/get_recommendations.dart';
import 'features/makeup/domain/usecases/add_review.dart';
import 'features/makeup/domain/usecases/get_reviews_by_product.dart';
import 'features/makeup/presentation/pages/selector_page.dart';
import 'injection_container.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.initLocator();
  runApp(const MakeupApp());
}

class MakeupApp extends StatelessWidget {
  const MakeupApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => MakeupBloc(
            getRecs: di.sl<GetRecommendations>(),
            addReview: di.sl<AddReview>(),
            getReviews: di.sl<GetReviewsByProduct>(),
          ),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.pink),
        home: const SelectorPage(),
      ),
    );
  }
}
