import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class FolderCard extends StatelessWidget {
  final String title;
  final String date;
  final String iconPath;
  final Color color;
  final Color titleColor;
  final Color subTitleColor;
  final double alpha;

  const FolderCard({
    super.key,
    required this.title,
    required this.date,
    required this.iconPath,
    required this.color,
    required this.titleColor,
    required this.subTitleColor,
    this.alpha = 0.4, // default transparansi 40%
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 148.0,
      height: 106.0,
      padding: const EdgeInsets.only(left: 15.0, right: 15.0, top: 16.0),
      decoration: BoxDecoration(
        color: color.withValues(alpha: alpha), // transparansi
        borderRadius: BorderRadius.circular(10.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// ICON & MENU
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.asset(iconPath, height: 35.0, width: 28.0),
              const Icon(Icons.more_vert),
            ],
          ),

          const SizedBox(height: 4.0),

          /// TITLE
          Text(
            title,
            style: GoogleFonts.montserrat(
              fontSize: 15.0,
              fontWeight: FontWeight.w500,
              color: titleColor,
            ),
          ),

          /// DATE
          Text(
            date,
            style: GoogleFonts.montserrat(
              fontSize: 10.0,
              fontWeight: FontWeight.w400,
              color: subTitleColor,
            ),
          ),
        ],
      ),
    );
  }
}
