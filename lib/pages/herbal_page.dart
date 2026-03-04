import 'package:flutter/material.dart';
import '../widgets/card_item.dart';
import '../data/herbal_data.dart';
import 'detail_herbal_page.dart';

class HerbalPage extends StatelessWidget {
  final String keluhan;

  const HerbalPage({super.key, required this.keluhan});

  @override
  Widget build(BuildContext context) {
    final herbs = herbalDatabase[keluhan] ?? [];
    double statusBar = MediaQuery.of(context).padding.top;
    double cardWidth =
        (MediaQuery.of(context).size.width - 48) / 2;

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
                  padding:
                      EdgeInsets.fromLTRB(24, statusBar + 70, 24, 45),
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
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        keluhan,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        "Tanaman herbal yang direkomendasikan",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                /// LIST HERBAL
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    spacing: 16,
                    runSpacing: 16,
                    children: herbs.map((herbal) {
                      return SizedBox(
                        width: cardWidth,
                        child: CardItem(
                          title: herbal.nama,
                          imagePath: herbal.imagePath,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailHerbalPage(
                                  namaHerbal: herbal.nama,
                                  manfaat: herbal.manfaat,
                                  langkahOlah: herbal.langkah,
                                  imagePath: herbal.imagePath,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),

                const SizedBox(height: 50),
              ],
            ),
          ),

          /// TBL BACK
          Positioned(
            top: statusBar + 25,
            left: 20,
            child: const _BackButton(),
          ),
        ],
      ),
    );
  }
}

class _BackButton extends StatefulWidget {
  const _BackButton();

  @override
  State<_BackButton> createState() => _BackButtonState();
}

class _BackButtonState extends State<_BackButton> {
  bool isHover = false;
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHover = true),
      onExit: (_) => setState(() => isHover = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => isPressed = true),
        onTapUp: (_) {
          setState(() => isPressed = false);
          Navigator.pop(context);
        },
        onTapCancel: () => setState(() => isPressed = false),
        child: AnimatedScale(
          duration: const Duration(milliseconds: 150),
          scale: isPressed ? 0.9 : 1,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(
                  isHover ? 0.35 : 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.arrow_back,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}