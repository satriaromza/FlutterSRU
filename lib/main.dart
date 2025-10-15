import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'utils/theme_provider.dart';
import 'views/home_view.dart';

Future<void> main() async {
  // memastikan Flutter siap sebelum menjalankan kode Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi Firebase menggunakan file firebase_options.dart
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    // Menggunakan ChangeNotifierProvider untuk (dark mode)
    return ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      builder: (context, _) {
        final themeProvider = Provider.of<ThemeProvider>(context);
        return MaterialApp(
          title: 'Aplikasi Berita',
          themeMode: themeProvider.themeMode, // Mengambil mode tema dari provider
          theme: MyThemes.lightTheme,         // Tema terang
          darkTheme: MyThemes.darkTheme,      // Tema gelap
          home: const HomeView(),             // Halaman utama aplikasi berita
          debugShowCheckedModeBanner: false, 
        );
      },
    );
  }
}

