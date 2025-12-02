import 'package:flutter/material.dart';
import 'package:flutter_beginner_submission_dicoding/pages/home.dart';
import 'package:google_fonts/google_fonts.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF2F2F2),
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              height: 107,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 210,
                    height: 107,
                    decoration: BoxDecoration(
                      color: Color(0xffffffff),
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(60.0),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.white.withValues(
                            alpha: 0.4,
                          ), // shadow putih
                          blurRadius: 18,
                          spreadRadius: 1,
                          offset: Offset(0, 4), // jatuh ke bawah
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset('assets/images/profile.png'),
                          SizedBox(width: 10),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Fharhan Amrin',
                                style: GoogleFonts.montserrat(
                                  color: Color(0xff22215B),
                                  fontSize: 14.0,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Junior Flutter Developer',
                                style: GoogleFonts.montserrat(
                                  color: Color(0xff7B7F9E),
                                  fontSize: 8.0,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) {
                            return Home();
                          },
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(right: 26.0),
                      child: Icon(Icons.close),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 100.0),
            Row(
              spacing: 10.0,
              children: [
                Container(
                  width: 6.0,
                  height: 40.0,
                  decoration: BoxDecoration(color: Color(0xff567DF4)),
                ),
                Text(
                  'Home',
                  style: GoogleFonts.montserrat(
                    color: Color(0xff22215B),
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.0),
            Row(
              spacing: 10.0,
              children: [
                SizedBox(width: 6.0, height: 40.0),
                Text(
                  'Profile',
                  style: GoogleFonts.montserrat(
                    color: Color(0xff22215B),
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.0),
            Row(
              spacing: 10.0,
              children: [
                SizedBox(width: 6.0, height: 40.0),
                Text(
                  'Storage',
                  style: GoogleFonts.montserrat(
                    color: Color(0xff22215B),
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.0),
            Row(
              spacing: 10.0,
              children: [
                SizedBox(width: 6.0, height: 40.0),
                Text(
                  'Settings',
                  style: GoogleFonts.montserrat(
                    color: Color(0xff22215B),
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.0),
            Row(
              spacing: 10.0,
              children: [
                SizedBox(width: 6.0, height: 40.0),
                Text(
                  'Help',
                  style: GoogleFonts.montserrat(
                    color: Color(0xff22215B),
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            SizedBox(height: 140.0),
            Row(
              spacing: 10.0,
              children: [
                SizedBox(width: 6.0, height: 60.0),
                Icon(Icons.power_settings_new),
                Text(
                  "Logout",
                  style: GoogleFonts.montserrat(
                    color: Color(0xff22215B),
                    fontSize: 16.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            SizedBox(height: 40.0),
            Row(
              spacing: 10.0,
              children: [
                SizedBox(width: 6.0, height: 60.0),
                Text(
                  "Version 1.0.0",
                  style: GoogleFonts.montserrat(
                    color: Color(0xff22215B),
                    fontSize: 12.0,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
