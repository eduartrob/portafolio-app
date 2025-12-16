import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'presentation/providers/portfolio_provider.dart';
import 'presentation/theme/app_theme.dart';
import 'presentation/pages/portfolio_screen.dart';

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
