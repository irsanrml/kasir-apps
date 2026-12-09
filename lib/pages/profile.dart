import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tugas5/colors.dart';
import 'package:tugas5/components/components.dart';
import 'package:tugas5/pages/login.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Widget buildTile({required String label}) {
    return InkWell(
      onTap: () {},
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Row(
          spacing: 12,
          children: [
            Expanded(
              child: SubtitleText(text: label, weight: FontWeight.w500),
            ),
            Icon(LucideIcons.chevronRight),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile',
          style: TextStyle(
            color: AppColors.primary,
            fontFamily: GoogleFonts.poppins().fontFamily,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 32,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 100,
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(100),
                    child: Image.asset(
                      'assets/images/profile.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SubtitleText(text: 'Irsan Ramli', textAlign: TextAlign.center),
              ],
            ),
            Column(
              children: [
                buildTile(label: 'Ubah Profile'),
                Divider(height: 1, color: AppColors.secondary),
                buildTile(label: 'Perangkat Cetak'),
                Divider(height: 1, color: AppColors.secondary),
                buildTile(label: 'Bahasa'),
                Divider(height: 1, color: AppColors.secondary),
                buildTile(label: 'Informasi Aplikasi'),
                Divider(height: 1, color: AppColors.secondary),
                buildTile(label: 'Layanan Pelanggan'),
              ],
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                  (_) => false,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.danger,
              ),
              child: Text('Keluar'),
            ),
            RegulerText(
              text: 'Versi 1.0.0',
              textAlign: TextAlign.center,
              color: AppColors.secondary,
            ),
          ],
        ),
      ),
    );
  }
}
