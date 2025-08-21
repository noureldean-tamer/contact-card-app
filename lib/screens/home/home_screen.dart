import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:veilux_connect/L10n/app_localizations.dart';

import '../../core/data/platforms_data.dart';
import '../../core/models/social_platform.dart';
import '../qr/qr_screen.dart';
import '../settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _scale = Tween<double>(begin: 0.7, end: 1.0)
        .animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _openPlatform(SocialPlatform platform) {
    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 600),
        pageBuilder: (_, animation, __) {
          return FadeTransition(
            opacity: animation,
            child: QRScreen(platform: platform),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFF000B57), // كحلي أساسي
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Veilux",
          style: TextStyle(
            color: const Color(0xFFF4CD30), // دهبي
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Color(0xFFF4CD30)),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsScreen()),
              );
            },
          ),
        ],
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF000B57), Color(0xFF111111)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // اللوجو بأنيميشن
              FadeTransition(
                opacity: _fade,
                child: ScaleTransition(
                  scale: _scale,
                  child: Hero(
                    tag: 'veilux_logo',
                    child: SvgPicture.asset(
                      'images/Veilux.svg',
                      width: size.width * 0.7,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // النص الترحيبي
              Text(
                loc.home_title,
                style: GoogleFonts.amiri(textStyle: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                loc.home_subtitle,
                style: GoogleFonts.amiri(
                  textStyle: TextStyle(
                  color: Colors.white70,
                  fontSize: 25,
                ),
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),

              // أيقونات المنصات
              Wrap(
                spacing: 20,
                runSpacing: 20,
                alignment: WrapAlignment.center,
                children: PlatformsData.all.map((platform) {
                  return GestureDetector(
                    onTap: () => _openPlatform(platform),
                    child: Hero(
                      tag: platform.name,
                      child: CircleAvatar(
                        radius: 36,
                        backgroundColor: const Color(0xFF000B57), // دهبي
                        child: Icon(
                          platform.icon,
                          color: const Color(0xFFF4CD30), // كحلي غامق للأيقونة
                          size: 30,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
