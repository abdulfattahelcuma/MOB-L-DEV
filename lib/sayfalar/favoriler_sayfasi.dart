import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../modeller/sehir.dart';
import 'detay_sayfasi.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  List<Sehir> favoriSehirler = [];

  @override
  void initState() {
    super.initState();
    _favorileriGetir();
  }

  Future<void> _favorileriGetir() async {
    final prefs = await SharedPreferences.getInstance();
    List<String> kayitliFavoriler = prefs.getStringList('favoriler_isimler') ?? [];

    setState(() {
      favoriSehirler = sehirlerListesi
          .where((sehir) => kayitliFavoriler.contains(sehir.isim))
          .toList();
    });
  }
  
  Future<void> _favoridenSil(String isim) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> kayitliFavoriler = prefs.getStringList('favoriler_isimler') ?? [];
    kayitliFavoriler.remove(isim);
    await prefs.setStringList('favoriler_isimler', kayitliFavoriler);
    
    setState(() {
      favoriSehirler.removeWhere((element) => element.isim == isim);
    });
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('$isim favorilerden çıkarıldı'),
          backgroundColor: const Color(0xFF1E1E1E),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Favori Rotalarım'),
      ),
      body: favoriSehirler.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.white.withOpacity(0.2)),
                  const SizedBox(height: 20),
                  const Text(
                    "Henüz keşfedilecek bir yer seçmediniz.",
                    style: TextStyle(color: Colors.white54, fontSize: 16),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: favoriSehirler.length,
              itemBuilder: (context, index) {
                final sehir = favoriSehirler[index];
                return Dismissible(
                  key: Key(sehir.isim),
                  direction: DismissDirection.endToStart,
                  onDismissed: (direction) {
                    _favoridenSil(sehir.isim);
                  },
                  background: Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: const Icon(Icons.delete, color: Colors.white),
                  ),
                  child: GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(secilenSehir: sehir),
                        ),
                      ).then((_) => _favorileriGetir());
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E1E1E),
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          )
                        ],
                      ),
                      child: Row(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(15),
                              bottomLeft: Radius.circular(15),
                            ),
                            child: Image.network(
                              sehir.resimUrl,
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  sehir.isim,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "Hemen Keşfet",
                                  style: TextStyle(
                                    color: const Color(0xFFD4AF37).withOpacity(0.8),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Icon(Icons.arrow_forward_ios, color: Colors.white54, size: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
