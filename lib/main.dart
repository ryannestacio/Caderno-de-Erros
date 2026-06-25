import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme.dart';
import 'providers/caderno_provider.dart';
import 'screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final provider = CadernoProvider();
  await provider.init();
  runApp(MyApp(provider: provider));
}

class MyApp extends StatelessWidget {
  final CadernoProvider provider;

  const MyApp({required this.provider, super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider.value(value: provider)],
      child: MaterialApp(
        title: 'Caderno de Erros',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.getTheme(),
        home: const HomeScreen(),
      ),
    );
  }
}
