import 'package:flutter/material.dart';
import 'package:news_appgetx/main.dart';
import 'package:news_appgetx/page/home_page.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  static const Duration splashDuration = Duration(seconds: 3);

  Future<void> _Next() async {
    await Future<void>.delayed(splashDuration);
    if (!mounted) return; //buat ngecek kita masih di halaman itu apa angga
    //mounted adalah sebuah property yang ada di stateful widget yang digunakan untuk mengecek a
    //pakah widget masih terpasang di widget tree atau tidak. jika mounted bernilai true maka 
    //widget masih terpasang, jika false maka widget sudah tidak terpasang lagi.

    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (context) => const HomePageScreen()),
    );
  }

  @override
  // initstate itu adalah sesuatu yang pertama kali dijalankan
  // ketika page dibuka atau di akses. dan cuma dijalankan sekali saja
  void initState() {
    super.initState();
    _Next();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainApp.beige,
      // SafeArea itu dipake kalau misalnya dipagenya ga pake appbar
      // jadi biar UI nya ga keganggu sama statusbar, navigation bar atau notch di hp
      body: SafeArea(
        child: Center(
          child: ClipRRect(
            // ClipRRect itu buat ngasih border radius ke image, 
            // jadi gambarnya bisa jadi bulat atau rounded gitu, tergantung border radius yang kita kasih
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              "assets/images/catzaynie.jpg",
              width: 160,
              height: 160,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    color: MainApp.navy.withValues(alpha: 0.1),
                    borderRadius:  BorderRadius.circular(24),
                  ),
                  child: Icon(
                    Icons.newspaper_rounded,
                    size: 65,
                    color: MainApp.navy,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
