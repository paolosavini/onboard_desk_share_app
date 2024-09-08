import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:progetto_esame/pages/booking_page.dart';
import 'package:progetto_esame/pages/profile_page.dart';
import 'package:progetto_esame/pages/home_page.dart';

class TabletPcLayout extends StatefulWidget {
  const TabletPcLayout({super.key});

  @override
  State<TabletPcLayout> createState() => _TabletPcLayoutState();
}

class _TabletPcLayoutState extends State<TabletPcLayout> {
  int currentPage = 0;
  final PageController _page = PageController();

  void navigateToHomePage() {
    setState(() {
      currentPage = 0;
      _page.jumpToPage(0); // Passa alla HomePage (indice 0)
    });
  }

  @override
  Widget build(BuildContext context) {
    // Calcola la larghezza dello schermo
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.grey[300],
      // La Sidebar sarà in una row per essere sempre visibile
      body: Row(
        children: [
          // Barra laterale custom con Drawer
          Container(
            width: screenWidth *
                0.25, // Occupa il 25% della larghezza dello schermo
            color: Colors.yellow[100], // Imposta sfondo giallo
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 50), // Spazio dall'alto
                // Immagine del logo
                Center(
                  child: Image.asset(
                    'lib/images/logo_uni.png',
                  ),
                ),
                const SizedBox(height: 30), // Spazio dopo l'immagine
                // Elementi della sidebar
                _buildDrawerItem(
                  icon: FontAwesomeIcons.house,
                  label: 'Home',
                  isSelected: currentPage == 0,
                  onTap: () {
                    setState(() {
                      currentPage = 0;
                      _page.jumpToPage(0);
                    });
                  },
                ),
                _buildDrawerItem(
                  icon: FontAwesomeIcons.solidCalendarCheck,
                  label: 'Prenota',
                  isSelected: currentPage == 1,
                  onTap: () {
                    setState(() {
                      currentPage = 1;
                      _page.jumpToPage(1);
                    });
                  },
                ),
                _buildDrawerItem(
                  icon: FontAwesomeIcons.solidUser,
                  label: 'Profilo',
                  isSelected: currentPage == 2,
                  onTap: () {
                    setState(() {
                      currentPage = 2;
                      _page.jumpToPage(2);
                    });
                  },
                ),
              ],
            ),
          ),
          // Il contenuto occupa il restante 75% della larghezza
          Expanded(
            child: PageView(
              controller: _page,
              onPageChanged: (value) {
                setState(() {
                  currentPage = value;
                });
              },
              children: <Widget>[
                const HomePage(),
                BookingPage(onNavigateToPage: navigateToHomePage),
                const ProfilePage(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Funzione per creare ogni elemento del Drawer (icona + testo affiancati)
  Widget _buildDrawerItem({
    required IconData icon,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
        color: isSelected ? Colors.yellow[300] : Colors.transparent,
        child: Row(
          children: [
            FaIcon(
              icon,
              color: isSelected ? Colors.black : Colors.black38,
              size: 24,
            ),
            const SizedBox(width: 20), // Spazio tra icona e testo
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black : Colors.black38,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontSize: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
