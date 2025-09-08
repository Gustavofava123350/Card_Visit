import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/fund.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: const ContactCard(),
        ),
      ),
    );
  }
}

class ContactCard extends StatelessWidget {
  const ContactCard({super.key});

  void _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Não foi possível abrir $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 350,
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.cyanAccent, width: 2),
          color: Colors.black.withOpacity(0.7),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage(
                'assets/images/img.png',
              ), // sua imagem
            ),
            const SizedBox(height: 10),
            const Text(
              'GUSTAVO M  FAVA',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              'PROGRAMADOR',
              style: TextStyle(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 20,
              children: [
                IconButton(
                  icon: const FaIcon(
                    FontAwesomeIcons.instagram,
                    color: Colors.cyanAccent,
                  ),
                  onPressed: () => _launchURL(
                    'https://www.instagram.com/gustavo_fava_autista_/',
                  ),
                ),
                IconButton(
                  icon: const FaIcon(
                    FontAwesomeIcons.whatsapp,
                    color: Colors.greenAccent,
                  ),
                  onPressed: () => _launchURL('https://wa.me/5516997134009'),
                ),
                IconButton(
                  icon: const FaIcon(
                    FontAwesomeIcons.github,
                    color: Colors.white,
                  ),
                  onPressed: () =>
                      _launchURL('https://github.com/Gustavofava123350'),
                ),
                IconButton(
                  icon: const Icon(Icons.facebook, color: Colors.blueAccent),
                  onPressed: () => _launchURL(
                    'https://www.facebook.com/gustavofava.13/?locale=pt_BR',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            const Text(
              ' @Fava_Desenvolvimento',
              style: TextStyle(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
