import 'dart:convert';
import 'package:http/http.dart' as http;

class HavaDurumuServisi {
  // Open-Meteo مجاني ولا يتطلب مفتاح API (ممتاز لمشروع طلابي)
  Future<String> havaDurumuGetir(double enlem, double boylam) async {
    final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=$enlem&longitude=$boylam&current_weather=true');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final veri = json.decode(response.body);
        final sicaklik = veri['current_weather']['temperature'];
        // نرجع القيمة بالدرجة المئوية
        return "$sicaklik °C"; 
      } else {
        return "Hata";
      }
    } catch (e) {
      print("İnternet hatası: $e");
      return "Hata";
    }
  }
}
