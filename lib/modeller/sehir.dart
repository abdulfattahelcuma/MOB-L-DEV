class Sehir {
  final String isim;
  final double enlem;
  final double boylam;
  final String resimUrl;
  final String aciklama;

  Sehir({
    required this.isim,
    required this.enlem,
    required this.boylam,
    required this.resimUrl,
    required this.aciklama,
  });
}

// قائمة بيانات نموذجية (نستخدم قائمة مؤقتة بدلاً من قاعدة البيانات)
List<Sehir> sehirlerListesi = [
  Sehir(
    isim: "İstanbul",
    enlem: 41.0082,
    boylam: 28.9784,
    resimUrl: "https://images.unsplash.com/photo-1588668214407-6ea9a6d8c272?auto=format&fit=crop&w=800&q=80",
    aciklama: "Asya ve Avrupa'yı birbirine bağlayan, tarihi ve kültürel zenginlikleriyle büyüleyen eşsiz bir metropol.",
  ),
  Sehir(
    isim: "Ankara",
    enlem: 39.9334,
    boylam: 32.8597,
    resimUrl: "https://images.unsplash.com/photo-1449844908441-8829872d2607?auto=format&fit=crop&w=800&q=80",
    aciklama: "Türkiye'nin kalbi ve başkenti; tarihi Cumhuriyet binaları ve Anıtkabir ile gurur kaynağımız.",
  ),
  Sehir(
    isim: "İzmir",
    enlem: 38.4192,
    boylam: 27.1287,
    resimUrl: "https://images.unsplash.com/photo-1498307833015-e7b400441eb8?auto=format&fit=crop&w=800&q=80",
    aciklama: "Ege'nin incisi; kordon boyu, tarihi Saat Kulesi ve sıcak insanlarıyla huzur dolu bir sahil kenti.",
  ),
  Sehir(
    isim: "Antalya",
    enlem: 36.8969,
    boylam: 30.7133,
    resimUrl: "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?auto=format&fit=crop&w=800&q=80",
    aciklama: "Türkiye'nin turizm başkenti; masmavi denizi, tarihi antik kentleri ve şelaleleriyle bir tatil cenneti.",
  ),
  Sehir(
    isim: "Bursa",
    enlem: 40.1828,
    boylam: 29.0667,
    resimUrl: "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=800&q=80",
    aciklama: "Osmanlı'nın ilk başkenti; yeşili, Uludağ'ı ve tarihi dokusuyla kültür kokan şehir.",
  ),
];
