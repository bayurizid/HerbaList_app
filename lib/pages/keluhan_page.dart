import 'package:flutter/material.dart';
import '../widgets/card_item.dart';
import 'herbal_page.dart';
import '../data/herbal_data.dart';

class KeluhanPage extends StatelessWidget {
  const KeluhanPage({super.key});

  @override
  Widget build(BuildContext context) {
    double cardWidth =
        (MediaQuery.of(context).size.width - 48) / 2;

    double statusBar = MediaQuery.of(context).padding.top;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F9),
      body: Stack(
        children: [

          SingleChildScrollView(
            child: Column(
              children: [

                /// BAG HEADER
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.fromLTRB(
                      24, statusBar + 30, 24, 40),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF0F3D2E),
                        Color(0xFF1B5E20),
                        Color(0xFF43A047),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(50),
                      bottomRight: Radius.circular(50),
                    ),
                  ),
                  child: const Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        "HerbaList 🌿",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Solusi herbal alami\nuntuk kesehatan modern",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Pilih Keluhan",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: [
                      _buildCard(context, cardWidth, "Batuk"),
                      _buildCard(context, cardWidth, "Maag"),
                      _buildCard(context, cardWidth, "Masuk Angin"),
                      _buildCard(context, cardWidth, "Pegal Linu"),
                      _buildCard(context, cardWidth, "Sakit Kepala"),
                      _buildCard(context, cardWidth, "Hipertensi Ringan"),
                    ],
                  ),
                ),

                const SizedBox(height: 50),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(
      BuildContext context, double width, String title) {
    return SizedBox(
      width: width,
      child: CardItem(
        title: title,
        imagePath: keluhanImages[title] ?? "assets/images/Contoh.png",
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => HerbalPage(keluhan: title),
            ),
          );
        },
      ),
    );
  }
}