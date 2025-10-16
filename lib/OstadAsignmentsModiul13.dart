import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OstadAssignmentsModiul13 extends StatefulWidget {
  const OstadAssignmentsModiul13({super.key});

  @override
  State<OstadAssignmentsModiul13> createState() =>
      _OstadAssignmentsModiul13State();

}

class _OstadAssignmentsModiul13State extends State<OstadAssignmentsModiul13> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Image.network(
              "https://i.postimg.cc/SxDyr8dY/unnamed-removebg-preview.png",
              height: 45,
            ),
            const Text(" Ostad", style: TextStyle(fontWeight: FontWeight.w600)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Row(
              children: [
                CoursesColumn(
                  CoursesColumnPhotolink:
                      'https://i.postimg.cc/y89WBnFQ/Javascript.jpg',
                  CoursesColumnPhotoSize:130,
                  BatchNumber: '১১',
                  SitNumber: '৬',
                  Day: '৬',
                  CourseName:
                      'Full Stack Web Development with JavaScript (MERN)',
                ),
                CoursesColumn(
                  CoursesColumnPhotolink:
                      'https://i.postimg.cc/h46ChbJ5/Python-2.jpg',
                  BatchNumber: '৬',
                  SitNumber: '৮৬',
                  Day: '৪০',
                  CourseName:
                      'Full Stack Web Development with Python,Django & React',
                ),
              ],
            ),
            Row(
              children: [
                CoursesColumn(
                  CoursesColumnPhotolink:
                      'https://i.postimg.cc/W4V256F9/Screenshot-2025-10-16-105956.png',
                  BatchNumber: "৭",
                  CoursesColumnPhotoSize:125,
                  SitNumber: '৭৫',
                  Day: '৩৯',
                  CourseName:
                      'Full Stack Web Development with ASP.net Core',
                ),
                CoursesColumn(
                  CoursesColumnPhotolink:
                      'https://i.postimg.cc/wx0mbWVM/SSQA.jpg',
                  BatchNumber: '১৩',
                  SitNumber: '৬৫',
                  Day: '৪১',
                  CourseName:
                      'SQA: Manual & Automated Testing ',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class CoursesColumn extends StatelessWidget {
  final String CoursesColumnPhotolink;
  final double? CoursesColumnPhotoSize;
  final String BatchNumber;
  final String SitNumber;
  final String Day;
  final String CourseName;
  const CoursesColumn({
    super.key,
    required this.CoursesColumnPhotolink,
    required this.BatchNumber,
    required this.SitNumber,
    required this.Day,
    required this.CourseName,
    this.CoursesColumnPhotoSize,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 330,
      width: 203,
      child: Card(
        color: Colors.white38,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Column(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(10),
                    topLeft: Radius.circular(10),
                  ),
                  child: Image.network(
                    "$CoursesColumnPhotolink",
                    height: CoursesColumnPhotoSize ?? 130,
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(10),
                      bottomLeft: Radius.circular(10),
                    ),
                  ),
                  height: 190,
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Column(mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              seatAndBatchWidget(
                                ContarinerWidth: 45,
                                Title: 'ব্যাচ $BatchNumber',
                                // এখানে icon নাই
                              ),
                              seatAndBatchWidget(
                                ContarinerWidth: 120,
                                Title: '$SitNumber সিট বাকি',
                                iconData: Icons.people_alt_outlined,
                                iconSize: 18,
                              ),
                            ],
                          ),
                          seatAndBatchWidget(
                            ContarinerWidth: 100,
                            Title: "$Day দিন বাকি",
                            iconData: Icons.watch_later_outlined,
                            iconSize: 16,
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(5.0),
                        child: Text(
                          "$CourseName",
                          style: GoogleFonts.roboto(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Align(alignment: Alignment.bottomCenter,
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            fixedSize: const Size(200, 35),
                            foregroundColor: Colors.black
                          ),
                          child: Row(
                            children: [
                              SizedBox(width: 25),
                              Text(
                                "বিস্তারিত দেখুন",
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                              Icon(Icons.arrow_forward, size: 21),
                            ],
                          ),
                        ),
                      ),
                    ],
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

class seatAndBatchWidget extends StatelessWidget {
  final double ContarinerWidth;
  final String Title;
  final double? iconSize;
  final IconData? iconData; // ✅ optional icon

  const seatAndBatchWidget({
    super.key,
    required this.ContarinerWidth,
    required this.Title,
    this.iconData,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 29,
      width: ContarinerWidth,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(7),
        color: Colors.transparent,
      ),
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        child: Row(
          children: [
            if (iconData != null) ...[
              Icon(iconData, color: Colors.grey, size: iconSize),
            ],
            Text(
              Title,
              style: GoogleFonts.roboto(
                fontSize: 11,
                color: Colors.grey,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
