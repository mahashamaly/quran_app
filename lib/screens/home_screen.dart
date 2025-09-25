import 'package:flutter/material.dart';
import 'package:quran_app/models/SurahModel.dart';

import 'package:quran_app/screens/details_screen.dart';
import 'package:quran_app/services/apiService.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Surahmodel> surahs = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
       loadData();
  }
Future<void> loadData() async {
  final loadedSurahs = await Apiservice.fetchSurahs();  // استدعاء الدالة التي أنشأناها
  setState(() {
    surahs = loadedSurahs; // تحديث القائمة
  });
}

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
     backgroundColor: const Color(0xFF0B3D2E), 
        centerTitle: true,
          
    
        title: Text("القرآن الكريم",
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          fontFamily: "Amiri",
          color: Colors.white
        ),
        ),
        
      ),
      body:surahs.isEmpty?Center(child: CircularProgressIndicator()) // أثناء التحميل
      :ListView.builder(
          padding: const EdgeInsets.all(16),
        itemCount:surahs.length ,
        itemBuilder: (context,index){
          return Card(
         color: Colors.greenAccent.withOpacity(0.1),
       
            shape:RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)) ,
             margin: const EdgeInsets.symmetric(vertical: 8),
              child: ListTile(
              title: Text(surahs[index].name,
               textAlign: TextAlign.right,
              style: TextStyle(
                fontFamily: 'Amiri',
                fontSize:20,
                fontWeight: FontWeight.w500,
                
      
              ),),
              trailing: Icon(Icons.arrow_forward_ios,),
              onTap: () {
                final Surah=surahs[index];
                Navigator.push(context, MaterialPageRoute(builder: (BuildContext context){
                  return DetailsScreen(surah: Surah);

                }));
              },
            ),
      
          );
        }
        
        
        ),

      
    );
  }
}