import 'package:flutter/material.dart';
import 'package:flutter_beginner_submission_dicoding/pages/storage.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/folder_card.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Color(0xff22215B)),
            onPressed: () {},
          ),
        ],
        title: Text(
          'M Profile',
          style: GoogleFonts.montserrat(
            fontSize: 16.0,
            fontWeight: FontWeight.w600,
            color: Color(0xff22215B),
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.symmetric(horizontal: 30.0),
          child: Column(
            children: [
              SizedBox(height: 38.0),
              Container(
                width: 315.0,
                height: 209.0,
                decoration: BoxDecoration(
                  color: Color(0xff22215B),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Column(
                  children: [
                    SizedBox(height: 18.0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/profile.png',
                          height: 48.0,
                          width: 48.0,
                        ),
                      ],
                    ),
                    SizedBox(height: 12.0),
                    Text(
                      'Fharhan Amrin Sitanggang',
                      style: GoogleFonts.montserrat(
                        fontSize: 18.0,
                        fontWeight: FontWeight.w700,
                        color: Color(0xffffffff),
                      ),
                    ),
                    SizedBox(height: 10.0),
                    Text(
                      'UI / UX Designer',
                      style: GoogleFonts.montserrat(
                        fontSize: 12.0,
                        fontWeight: FontWeight.w400,
                        color: Color(0xffffffff),
                      ),
                    ),
                    SizedBox(height: 12.0),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Text(
                        'Lorem ipsum, atau ringkasnya lipsum, adalah teks standar yang ditempatkan untuk mendemostrasikan.',
                        style: GoogleFonts.montserrat(
                          fontSize: 12.0,
                          fontWeight: FontWeight.w400,
                          color: Color(0xffffffff),
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 34.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        'My Folders',
                        style: GoogleFonts.montserrat(
                          color: Color(0xff22215B),
                          fontSize: 15.0,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(Icons.arrow_drop_down),
                    ],
                  ),
                  Row(children: [Icon(Icons.menu), Icon(Icons.fullscreen)]),
                ],
              ),
              SizedBox(height: 14.0),
              Wrap(
                spacing: 20.0,
                runSpacing: 20.0,
                children: [
                  FolderCard(
                    title: "Mobile Apps",
                    date: 'December 14.2020',
                    iconPath: "assets/icons/folder-415EB6.png",
                    color: const Color(0xff567DF4),
                    titleColor: const Color(0xff567DF4),
                    subTitleColor: const Color(0xff567DF4),
                  ),
                  FolderCard(
                    title: "SVG Icons",
                    date: 'December 14.2020',
                    iconPath: "assets/icons/folder-FFB110.png",
                    color: const Color(0xffFFDE6C),
                    titleColor: const Color(0xffFFB110),
                    subTitleColor: const Color(0xffFFB110),
                  ),
                  FolderCard(
                    title: "Prototypes",
                    date: 'November 22.2020',
                    iconPath: "assets/icons/folder-AC4040.png",
                    color: const Color(0xffAC4141),
                    titleColor: const Color(0xffAC4040),
                    subTitleColor: const Color(0xffAC4040),
                  ),
                  FolderCard(
                    title: "Avatars",
                    date: 'November 22.2020',
                    iconPath: "assets/icons/folder-23B0B0.png",
                    color: const Color(0xff34DEDE),
                    titleColor: const Color(0xff23B0B0),
                    subTitleColor: const Color(0xff23B0B0),
                  ),
                ],
              ),
              SizedBox(height: 24.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recent Uploads',
                    style: GoogleFonts.montserrat(
                      color: Color(0xff22215B),
                      fontSize: 15.0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Icon(Icons.swap_vert),
                ],
              ),
              SizedBox(height: 12.0),
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return Storage();
                      },
                    ),
                  );
                },
                child: SizedBox(
                  width: double.infinity,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(child: Image.asset('assets/icons/word.png')),
                          SizedBox(width: 10.0),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Project.docs'),
                              Text('November 22.2020'),
                            ],
                          ),
                        ],
                      ),
                      Text('300kb'),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
