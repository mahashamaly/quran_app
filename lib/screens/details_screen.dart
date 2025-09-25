import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/SurahModel.dart';

class DetailsScreen extends StatefulWidget {
  final Surahmodel surah;

  const DetailsScreen({super.key, required this.surah});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  List<dynamic> ayahs = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchAyahs(widget.surah.number);
  }

  Future<void> fetchAyahs(int surahNumber) async {
    final response = await http.get(
      Uri.parse("https://api.alquran.cloud/v1/surah/$surahNumber/ar.alafasy"),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        ayahs = data['data']['ayahs'];
        isLoading = false;
      });
    } else {
      throw Exception("فشل في تحميل الآيات");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.surah.name,
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF0B3D2E),
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFE0F2F1), Color(0xFFB2DFDB)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: ayahs.map((a) {
                    return Container(
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            blurRadius: 5,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Text(
                        "${a['text']}  ۞", // رمز الزخرفة بين الآيات
                        textAlign: TextAlign.right,
                        style: const TextStyle(
                          fontFamily: 'Amiri',
                          fontSize: 22,
                          height: 1.8,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
    );
  }
}
