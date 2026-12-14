import 'package:material_ui/material_ui.dart';
import 'package:tugas5/helpers/database_helper.dart';
import 'package:tugas5/home.dart';
import 'package:tugas5/pages/kasir.dart';
import 'package:tugas5/pages/profile.dart';
import 'package:tugas5/pages/riwayat.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class MainPage extends StatefulWidget {
  const new({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int currentIndex = 0;

  @override
  initState() {
    super.initState();
    _getProducts();
  }

  Future<void> _getProducts() async {
    final data = await DatabaseHelper.instance.getProducts();
    print(data);
  }

  Widget get pages {
    switch (currentIndex) {
      case 0:
        return HomePage();
      case 1:
        return KasirPage();
      case 2:
        return RiwayatPage();
      case 3:
        return ProfilePage();
      default:
        return HomePage();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(LucideIcons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.scanLine),
            label: 'Kasir',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.scrollText),
            label: 'Riwayat',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.user),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
