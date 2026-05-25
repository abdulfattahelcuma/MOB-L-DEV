import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'dart:ui'; // من أجل تأثير الزجاج (Glassmorphism)
import '../modeller/sehir.dart';
import '../servisler/hava_durumu_servisi.dart';
import 'detay_sayfasi.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String konumHavaDurumu = "Yükleniyor...";
  String konumBilgisi = "Konum aranıyor...";

  @override
  void initState() {
    super.initState();
    _konumVeHavaDurumuAl();
  }

  Future<void> _konumVeHavaDurumuAl() async {
    try {
      LocationPermission izni = await Geolocator.checkPermission();
      if (izni == LocationPermission.denied) {
        izni = await Geolocator.requestPermission();
        if (izni == LocationPermission.denied) {
          setState(() {
            konumBilgisi = "Konum İzni Gerekli";
            konumHavaDurumu = "-";
          });
          return;
        }
      }

      Position pozisyon = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);
      setState(() {
        konumBilgisi = "Mevcut Konumunuz";
      });

      String hava = await HavaDurumuServisi().havaDurumuGetir(pozisyon.latitude, pozisyon.longitude);
      setState(() {
        konumHavaDurumu = hava;
      });
    } catch (e) {
      setState(() {
        konumBilgisi = "Konum Bulunamadı";
        konumHavaDurumu = "-";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          // SliverAppBar أنيق (يتقلص عند التمرير لأعلى)
          SliverAppBar(
            expandedHeight: 180.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
              title: const Text(
                'Keşfet',
                style: TextStyle(
                  color: Color(0xFFD4AF37),
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // تدرج لوني للخلفية
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xFF1E1E1E), Color(0xFF121212)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                  ),
                  // دائرة ذهبية للزينة
                  Positioned(
                    right: -50,
                    top: -50,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFFD4AF37).withOpacity(0.1),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // أداة (Widget) الموقع الحالي والطقس
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: _buildKonumKarti(),
            ),
          ),

          // عنوان المدن
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
              child: Text(
                "Popüler Destinasyonlar",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.1,
                ),
              ),
            ),
          ),

          // قائمة المدن
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final sehir = sehirlerListesi[index];
                return _buildSehirKarti(context, sehir);
              },
              childCount: sehirlerListesi.length,
            ),
          ),
          
          const SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
      ),
    );
  }

  // بطاقة الموقع/الطقس بتصميم Glassmorphism (تأثير الزجاج)
  Widget _buildKonumKarti() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.1), width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 10,
                spreadRadius: 2,
              )
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.location_on, color: Color(0xFFD4AF37), size: 28),
                  const SizedBox(height: 8),
                  Text(
                    konumBilgisi,
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Anlık Hava Durumu",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Text(
                konumHavaDurumu,
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w300,
                  color: Color(0xFFD4AF37),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // بطاقة متحركة لقائمة المدن (مدعومة بحركة Hero)
  Widget _buildSehirKarti(BuildContext context, Sehir sehir) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 500),
            pageBuilder: (context, animation, secondaryAnimation) => DetailScreen(secilenSehir: sehir),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        height: 160,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // صورة الخلفية (ستطير إلى صفحة التفاصيل بحركة Hero)
            Hero(
              tag: 'resim_${sehir.isim}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.network(
                  sehir.resimUrl,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // طبقة تدرج أسود (لقراءة النصوص بوضوح)
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [
                    Colors.black.withOpacity(0.8),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            // اسم المدينة وأيقونتها
            Positioned(
              bottom: 20,
              left: 20,
              child: Row(
                children: [
                  const Icon(Icons.place, color: Color(0xFFD4AF37), size: 20),
                  const SizedBox(width: 8),
                  Text(
                    sehir.isim,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 20,
              right: 20,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
              ),
            )
          ],
        ),
      ),
    );
  }
}
