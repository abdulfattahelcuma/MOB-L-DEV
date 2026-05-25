import 'package:flutter/material.dart';
import '../main.dart'; // للوصول إلى themeNotifier

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black87;
    final subTextColor = isDark ? Colors.white54 : Colors.black54;
    final cardColor = isDark ? const Color(0xFF1E1E1E) : Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),
            Center(
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFD4AF37), width: 2),
                ),
                child: CircleAvatar(
                  radius: 60,
                  backgroundColor: cardColor,
                  child: const Icon(Icons.person, size: 60, color: Color(0xFFD4AF37)),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              "ABDULFATTAH ELCUMA",
              style: TextStyle(
                color: textColor,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              "212802082",
              style: TextStyle(
                color: subTextColor,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 40),
            
            _buildAyarlarMenusu(
              context, 
              Icons.notifications_active_outlined, 
              "Bildirim Ayarları",
              () => _showBildirimDialog(context, isDark, cardColor, textColor)
            ),
            _buildAyarlarMenusu(
              context, 
              Icons.language, 
              "Dil Seçenekleri",
              () => _showDilDialog(context, isDark, cardColor, textColor, subTextColor)
            ),
            _buildAyarlarMenusu(
              context, 
              Icons.dark_mode_outlined, 
              "Görünüm (Siyah/Beyaz)",
              () => _showGorunumDialog(context, isDark, cardColor, textColor)
            ),
            _buildAyarlarMenusu(
              context, 
              Icons.info_outline, 
              "Hakkında",
              () => _showHakkindaDialog(context, cardColor, textColor)
            ),
            
            const SizedBox(height: 40),
            Text(
              "Gezgin App v1.0 Premium",
              style: TextStyle(color: subTextColor, fontSize: 12),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildAyarlarMenusu(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: isDark ? [] : [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))
        ],
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFD4AF37)),
        title: Text(
          title,
          style: TextStyle(color: isDark ? Colors.white : Colors.black87, fontSize: 16),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: isDark ? Colors.white54 : Colors.black38, size: 16),
        onTap: onTap,
      ),
    );
  }

  void _showBildirimDialog(BuildContext context, bool isDark, Color cardColor, Color textColor) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: cardColor,
          title: const Text('Bildirim Ayarları', style: TextStyle(color: Color(0xFFD4AF37))),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                title: Text('Anlık Hava Durumu Uyarıları', style: TextStyle(color: textColor)),
                value: true,
                onChanged: (val) {},
                activeColor: const Color(0xFFD4AF37),
              ),
              SwitchListTile(
                title: Text('Yeni Rota Önerileri', style: TextStyle(color: textColor)),
                value: false,
                onChanged: (val) {},
                activeColor: const Color(0xFFD4AF37),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Kapat', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD4AF37)),
              child: const Text('Kaydet', style: TextStyle(color: Colors.black)),
            ),
          ],
        );
      },
    );
  }

  void _showDilDialog(BuildContext context, bool isDark, Color cardColor, Color textColor, Color subTextColor) {
    showModalBottomSheet(
      context: context,
      backgroundColor: cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Dil Seçiniz / Select Language', style: TextStyle(color: Color(0xFFD4AF37), fontSize: 20, fontWeight: FontWeight.bold)),
              ),
              ListTile(
                leading: const Text("🇹🇷", style: TextStyle(fontSize: 24)),
                title: Text('Türkçe', style: TextStyle(color: textColor)),
                trailing: const Icon(Icons.check, color: Color(0xFFD4AF37)),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Text("🇬🇧", style: TextStyle(fontSize: 24)),
                title: Text('English', style: TextStyle(color: subTextColor)),
                onTap: () => Navigator.pop(context),
              ),
            ],
          ),
        );
      },
    );
  }

  void _showGorunumDialog(BuildContext context, bool isDark, Color cardColor, Color textColor) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: cardColor,
          title: const Text('Görünüm Seçimi', style: TextStyle(color: Color(0xFFD4AF37))),
          content: Text(
            'Uygulama temasını aşağıdan değiştirebilirsiniz.',
            style: TextStyle(color: textColor),
          ),
          actions: [
            TextButton(
              onPressed: () {
                themeNotifier.value = ThemeMode.light;
                Navigator.pop(context);
              },
              child: const Text('Açık Kalsın (Beyaz)', style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
            ),
            TextButton(
              onPressed: () {
                themeNotifier.value = ThemeMode.dark;
                Navigator.pop(context);
              },
              child: const Text('Koyu Kalsın (Siyah)', style: TextStyle(color: Color(0xFFD4AF37), fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  void _showHakkindaDialog(BuildContext context, Color cardColor, Color textColor) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: cardColor,
          title: const Row(
            children: [
              Icon(Icons.info, color: Color(0xFFD4AF37)),
              SizedBox(width: 10),
              Text('Hakkında', style: TextStyle(color: Color(0xFFD4AF37))),
            ],
          ),
          content: Text(
            'Gezgin App\nSürüm: 1.0.0 Premium\n\nBu uygulama Üniversite Dönem Projesi kapsamında geliştirilmiştir.\n\nGeliştirici:\nABDULFATTAH ELCUMA\n212802082',
            style: TextStyle(color: textColor, height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Kapat', style: TextStyle(color: Colors.grey)),
            ),
          ],
        );
      },
    );
  }
}
