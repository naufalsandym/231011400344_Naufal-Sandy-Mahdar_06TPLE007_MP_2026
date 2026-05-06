import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Workshop Kampus',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Color(0xFF0F172A),
      ),
      home: WorkshopPage(),
    );
  }
}

class WorkshopPage extends StatelessWidget {
  final List<Map<String, String>> workshops = [
    {
      "judul": "Flutter Basic",
      "tanggal": "10 Mei 2026",
      "lokasi": "Lab Komputer",
      "kuota": "30 Orang"
    },
    {
      "judul": "UI/UX Design",
      "tanggal": "12 Mei 2026",
      "lokasi": "Ruang A1",
      "kuota": "25 Orang"
    },
    {
      "judul": "Web Development",
      "tanggal": "15 Mei 2026",
      "lokasi": "Lab Web",
      "kuota": "20 Orang"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // 🔥 HEADER MODERN
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Text(
                    "Workshop",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(width: 6),
                  Text(
                    "Kampus",
                    style: TextStyle(
                      fontSize: 26,
                      color: Colors.cyanAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // 🔽 LIST
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(16),
                itemCount: workshops.length,
                itemBuilder: (context, index) {
                  final data = workshops[index];

                  return Container(
                    margin: EdgeInsets.only(bottom: 18),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(18),
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF1E293B),
                            Color(0xFF0F172A),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black54,
                            blurRadius: 10,
                          )
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            // 🔥 JUDUL
                            Text(
                              data["judul"]!,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 12),

                            // INFO
                            infoRow(Icons.calendar_today, data["tanggal"]!),
                            SizedBox(height: 6),
                            infoRow(Icons.location_on, data["lokasi"]!),
                            SizedBox(height: 6),
                            infoRow(Icons.people, data["kuota"]!),

                            SizedBox(height: 16),

                            // 🔥 CYBER BUTTON
                            Align(
                              alignment: Alignment.centerRight,
                              child: InkWell(
                                onTap: () {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: Colors.cyanAccent,
                                      content: Text(
                                        "Berhasil daftar ${data["judul"]}",
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ),
                                  );
                                },
                                borderRadius: BorderRadius.circular(12),
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 10),
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                        color: Colors.cyanAccent, width: 1.5),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.cyanAccent.withOpacity(0.5),
                                        blurRadius: 12,
                                      )
                                    ],
                                  ),
                                  child: Text(
                                    "DAFTAR",
                                    style: TextStyle(
                                      color: Colors.cyanAccent,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 1.5,
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.cyanAccent),
        SizedBox(width: 8),
        Text(text, style: TextStyle(color: Colors.white70)),
      ],
    );
  }
}