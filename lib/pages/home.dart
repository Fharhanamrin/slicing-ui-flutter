import 'package:flutter/material.dart';
import 'package:flutter_beginner_submission_dicoding/pages/profile.dart';
import 'package:flutter_beginner_submission_dicoding/pages/sidemenu.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/folder_card.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final TextEditingController _searchFolderController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.only(left: 30.0, right: 30.0),
          child: Column(
            children: [
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return SideMenu();
                      },
                    ),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Your Dribbox",
                      style: GoogleFonts.montserrat(
                        color: Color(0xff22215B),
                        fontSize: 24.0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Image.asset('assets/icons/setting.png'),
                  ],
                ),
              ),
              SizedBox(height: 36.0),
              TextField(
                controller: _searchFolderController,
                decoration: InputDecoration(
                  hintText: "Search Folder",
                  prefixIcon: Icon(Icons.search, color: Color(0xff22215B)),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xffEEF2FE)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: Color(0xff22215B)),
                  ),
                ),
              ),
              SizedBox(height: 30.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        'Recent',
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
              SizedBox(height: 30.0),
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
                  FolderCard(
                    title: "Design",
                    date: 'November 22.2020',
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
                    title: "Design",
                    date: 'November 22.2020',
                    iconPath: "assets/icons/folder-415EB6.png",
                    color: const Color(0xff567DF4),
                    titleColor: const Color(0xff567DF4),
                    subTitleColor: const Color(0xff567DF4),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) {
                return Profile();
              },
            ),
          );
        },
        backgroundColor: const Color(0xff22215B), // 🔥 ganti warna
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        child: Icon(
          Icons.add,
          size: 32, // perbesar icon
          color: Colors.white,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _searchFolderController.dispose();
    super.dispose();
  }
}
