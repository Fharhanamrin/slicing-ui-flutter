import 'package:flutter/material.dart';
import 'package:flutter_beginner_submission_dicoding/pages/home.dart';
import 'package:google_fonts/google_fonts.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset('assets/images/bg.png', fit: BoxFit.cover),
          ),
          SafeArea(
            child: SizedBox(
              width: double.infinity,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 80.0),
                    Image.asset(
                      'assets/images/pic-1.png',
                      width: 171.0,
                      height: 189.0,
                    ),
                    SizedBox(height: 24.0),
                    Text(
                      'Welcome To',
                      style: GoogleFonts.montserrat(
                        fontSize: 20,
                        fontWeight: FontWeight.w200,
                        color: Color(0xff22215B),
                      ),
                    ),
                    Text(
                      'Dirbbox',
                      style: GoogleFonts.montserrat(
                        fontSize: 38,
                        fontWeight: FontWeight.w700,
                        color: Color(0xff22215B),
                      ),
                    ),
                    SizedBox(height: 20.0),
                    Text(
                      "Best cloud storage platform for all\nbusiness and individuals to\nmanage there data",
                      style: GoogleFonts.montserrat(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff7B7F9E),
                      ),
                    ),
                    SizedBox(height: 24.0),
                    Text(
                      'Join For Free.',
                      style: GoogleFonts.montserrat(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xff7B7F9E),
                      ),
                    ),
                    SizedBox(height: 34.0),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: Color(0x1A567DF4), // 10%
                              padding: EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 24,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {},
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/icons/finger.png',
                                  width: 20,
                                  height: 20,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  "Smart id",
                                  style: GoogleFonts.montserrat(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xff567DF4),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 10), // jarak
                        Expanded(
                          child: FilledButton(
                            style: FilledButton.styleFrom(
                              backgroundColor: Color(0xff567DF4), // 10%
                              padding: EdgeInsets.symmetric(
                                vertical: 14,
                                horizontal: 24,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) {
                                    return Home();
                                  },
                                ),
                              );
                            },
                            child: Row(
                              children: [
                                Text(
                                  "Sign in",
                                  style: GoogleFonts.montserrat(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xffffffff),
                                  ),
                                ),
                                SizedBox(width: 10),
                                Image.asset(
                                  'assets/icons/panah-kanan.png',
                                  width: 20,
                                  height: 20,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 56.0),
                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        'Use Social Login',
                        style: GoogleFonts.montserrat(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xff1B1D28),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    SizedBox(height: 40.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      spacing: 20.0,
                      children: [
                        Image.asset(
                          'assets/icons/ig.png',
                          width: 20.42,
                          height: 20.42,
                        ),
                        Image.asset(
                          'assets/icons/twitter.png',
                          width: 20.42,
                          height: 20.42,
                        ),
                        Image.asset(
                          'assets/icons/fb.png',
                          width: 20.42,
                          height: 20.42,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
