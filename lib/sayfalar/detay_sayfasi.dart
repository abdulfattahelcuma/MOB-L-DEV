import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'dart:ui';
import '../modeller/sehir.dart';
import '../servisler/hava_durumu_servisi.dart';
import 'harita_sayfasi.dart';
import '../main.dart'; 

class DetailScreen extends StatefulWidget {
  final Sehir secilenSehir;

  const DetailScreen({super.key, required this.secilenSehir});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  String havaDurumu = "Yükleniyor...";
  bool favoriMi = false;

  @override
  void initState() {
    super.initState();
    _havaDurumuGetir();
    _favoriDurumunuKontrolEt();
  }

  Future<void> _havaDurumuGetir() async {
    String sonuc = await HavaDurumuServisi().havaDurumuGetir(
        widget.secilenSehir.enlem, widget.secilenSehir.boylam);
    setState(() {
      havaDurumu = sonuc;
    });
  }

  Future<void> _favoriDurumunuKontrolEt() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favoriler = prefs.getStringList('favoriler_isimler') ?? [];
    setState(() {
      favoriMi = favoriler.contains(widget.secilenSehir.isim);
    });
  }

  Future<void> _favoriDegistir() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> favoriler = prefs.getStringList('favoriler_isimler') ?? [];

    if (favoriMi) {
      favoriler.remove(widget.secilenSehir.isim);
    } else {
      favoriler.add(widget.secilenSehir.isim);
      _bildirimGonder(widget.secilenSehir.isim);
    }

    await prefs.setStringList('favoriler_isimler', favoriler);
    setState(() {
      favoriMi = !favoriMi;
    });
  }

  Future<void> _bildirimGonder(String sehirIsmi) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics =
        AndroidNotificationDetails(
            'premium_kanal', 'Gezgin Bildirimleri',
            importance: Importance.max, 
            priority: Priority.high,
            color: Color(0xFFD4AF37),
            icon: '@mipmap/ic_launcher');
    const NotificationDetails platformChannelSpecifics =
        NotificationDetails(android: androidPlatformChannelSpecifics);
    await flutterLocalNotificationsPlugin.show(
        0, 'Favorilere Eklendi', '$sehirIsmi gezi rotanıza eklendi.', platformChannelSpecifics);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 400.0,
            pinned: true,
            stretch: true,
            backgroundColor: const Color(0xFF1E1E1E),
            actions: [
              IconButton(
                icon: Icon(
                  favoriMi ? Icons.favorite : Icons.favorite_border,
                  color: favoriMi ? Colors.redAccent : Colors.white,
                  size: 30,
                ),
                onPressed: _favoriDegistir,
              ),
              const SizedBox(width: 10),
            ],
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'resim_${widget.secilenSehir.isim}',
                    child: Image.network(
                      widget.secilenSehir.resimUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.center,
                        colors: [
                          const Color(0xFF121212),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    child: Text(
                      widget.secilenSehir.isim,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // وصف المدينة
                  const Text(
                    "Hakkında",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD4AF37),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.secilenSehir.aciklama,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white70,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // الطقس بتأثير Glassmorphism
                  _buildHavaDurumuKarti(),
                  
                  const SizedBox(height: 40),
                  
                  // زر الخريطة
                  Center(
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          PageRouteBuilder(
                            pageBuilder: (context, animation, secondaryAnimation) => MapScreen(sehir: widget.secilenSehir),
                            transitionsBuilder: (context, animation, secondaryAnimation, child) {
                              var begin = const Offset(0.0, 1.0);
                              var end = Offset.zero;
                              var curve = Curves.easeInOutQuart;
                              var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                              return SlideTransition(position: animation.drive(tween), child: child);
                            },
                          ),
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          gradient: const LinearGradient(
                            colors: [Color(0xFFD4AF37), Color(0xFFA67C00)],
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFD4AF37).withOpacity(0.4),
                              blurRadius: 15,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.map_outlined, color: Colors.white, size: 28),
                            SizedBox(width: 10),
                            Text(
                              "Haritada Keşfet",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildHavaDurumuKarti() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.1)),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: const Color(0xFFD4AF37).withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.cloud_outlined, color: Color(0xFFD4AF37), size: 40),
              ),
              const SizedBox(width: 20),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Anlık Sıcaklık",
                    style: TextStyle(color: Colors.white54, fontSize: 16),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    havaDurumu,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
