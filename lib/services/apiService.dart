import 'dart:convert';

import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:quran_app/models/SurahModel.dart';

class Apiservice {
static Future<List<Surahmodel>>fetchSurahs()async{
    final response = await http.get(Uri.parse("https://api.alquran.cloud/v1/surah"));
    if(response.statusCode==200){
final data= jsonDecode(response.body);
final List surahList= data['data'];
return surahList.map((e)=>Surahmodel.fromJson(e)).toList();


    }else{
      throw Exception("فشل فى جلب السورة");
    }


}


}


