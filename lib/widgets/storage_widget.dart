import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StorageWidget extends StatelessWidget {
  final Color color; // warna kotak kecil & bar active
  final Color secondaryColor; // warna bar background
  final String title; // "Design Files"
  final String size; // "38.66 GB"

  const StorageWidget({
    super.key,
    required this.title,
    required this.size,
    required this.color,
    required this.secondaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// LEFT SIDE
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Color indicator + title
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    title,
                    style: GoogleFonts.montserrat(
                      color: const Color(0xff22215B),
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 4),

              /// Size text
              Padding(
                padding: const EdgeInsets.only(left: 20),
                child: Text(
                  size,
                  style: GoogleFonts.montserrat(
                    color: const Color(0xff22215B),
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),

          /// RIGHT SIDE BAR PROGRESS
          Row(
            children: [
              Container(
                width: 60,
                height: 10,
                decoration: BoxDecoration(
                  color: secondaryColor,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const SizedBox(width: 4),
              Container(
                width: 60,
                height: 10,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
