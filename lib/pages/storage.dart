import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/storage_widget.dart';

class Storage extends StatelessWidget {
  const Storage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Storage Details',
          style: GoogleFonts.montserrat(
            fontSize: 16.0,
            fontWeight: FontWeight.w600,
            color: Color(0xff22215B),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(left: 30, right: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                height: 180.0,
                // decoration: BoxDecoration(border: Border.all()),
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 0,
                    centerSpaceRadius: 30,
                    sections: [
                      PieChartSectionData(
                        color: Color(0xff415EB6),
                        value: 30,
                        radius: 50,
                      ),
                      PieChartSectionData(
                        color: Color(0xff567DF4),
                        value: 20,
                        radius: 50,
                      ),
                      PieChartSectionData(
                        color: Color(0xff22B07D),
                        value: 25,
                        radius: 50,
                      ),
                      PieChartSectionData(
                        color: Color(0xffFFB110),
                        value: 25,
                        radius: 50,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 26.0),
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    Text(
                      "Available",
                      style: GoogleFonts.montserrat(
                        fontSize: 20.0,
                        color: Color(0xff22215B),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      "43.36 GB",
                      style: GoogleFonts.montserrat(
                        fontSize: 24.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff22215B),
                      ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      "Total 128 GB",
                      style: GoogleFonts.montserrat(
                        fontSize: 20.0,
                        fontWeight: FontWeight.w400,
                        color: Color(0xff22215B),
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 26.0),

              StorageWidget(
                title: "Design Files",
                size: "38.66 GB",
                color: const Color(0xff22215B),
                secondaryColor: const Color(0xffEEF7FE),
              ),
              SizedBox(height: 26.0),
              StorageWidget(
                title: "Images",
                size: "38.66 GB",
                color: const Color(0xffFFC700),
                secondaryColor: const Color(0xffEEF7FE),
              ),
              SizedBox(height: 26.0),

              StorageWidget(
                title: "Vidio",
                size: "38.66 GB",
                color: const Color(0xff4CE364),
                secondaryColor: const Color(0xffEEF7FE),
              ),
              SizedBox(height: 26.0),
              StorageWidget(
                title: "Others",
                size: "38.66 GB",
                color: const Color(0xffFF842B),
                secondaryColor: const Color(0xffEEF7FE),
              ),
              SizedBox(height: 26.0),
            ],
          ),
        ),
      ),
    );
  }
}
