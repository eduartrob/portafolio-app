import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodel/portfolio_viewmodel.dart';
import 'view/theme/app_theme.dart';
import 'view/widgets/portfolio_screen.dart';

void main() {
  runApp(const PortafolioApp());
}

/// Main app widget with Provider setup
class PortafolioApp extends StatelessWidget {
  const PortafolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => PortfolioViewModel(username: 'eduartrob'),
      child: MaterialApp(
        title: 'Portfolio - Esduardo',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const PortfolioScreen(),
      ),
    );
  }
}
