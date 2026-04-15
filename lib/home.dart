import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  Home({super.key});

  List<Map<String, dynamic>> cardDetails = [
    {
      "batch": "১১",
      "seat": "৬",
      "days": "৬",
      "title": "Full Stack Web Development with JavaScript (MERN)",
      "image": "assets/image_1.png",
    },
    {
      "batch": "৬",
      "seat": "৮৬",
      "days": "৪০",
      "title": "Full Stack Web Development with Python, Django & React",
      "image": "assets/image_2.png",
    },
    {
      "batch": "৭",
      "seat": "৭৫",
      "days": "৩৯",
      "title": "Full Stack Web Development with ASP.Net Core",
      "image": "assets/image_3.png",
    },
    {
      "batch": "১৩",
      "seat": "৬৫",
      "days": "৪১",
      "title": "SQL: Manual & Automated Testing",
      "image": "assets/image_4.png",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.7,
          ),
          itemCount: cardDetails.length,
          itemBuilder: (context, index) {
            final item = cardDetails[index];

            return Card(
              child: Column(
                children: [
                  Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                        child: Image.asset(item["image"]),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Text(
                                  "ব্যাচ ${item["batch"]}",
                                  style: TextStyle(fontSize: 10),
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Row(
                                  children: [
                                    Icon(Icons.people, size: 10),
                                    Text(
                                      "${item["seat"]} সিট বাকি",
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Row(
                                  children: [
                                    Icon(Icons.access_time, size: 10),
                                    Text(
                                      "${item["days"]} দিন বাকি",
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  Divider(height: 10),

                  Padding(
                    padding: const EdgeInsets.only(left: 8, right: 8, top: 8),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          item["title"],
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),

                        SizedBox(height: 15),

                        // SizedBox(height: 10),
                        SizedBox(
                          width: double.maxFinite,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey.shade300,
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  5,
                                ), // Set your desired radius here
                              ),
                            ),
                            onPressed: () {},
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("বিস্তারিত দেখি"),
                                SizedBox(width: 10),
                                Icon(Icons.arrow_forward, size: 20),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
