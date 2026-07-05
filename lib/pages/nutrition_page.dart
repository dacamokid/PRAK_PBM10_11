import 'package:flutter/material.dart';

class NutritionPage extends StatelessWidget {
  const NutritionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/bg8.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(.35),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 10,
              ),
              child: Column(
                children: [
                  /// Banner
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        Image.asset(
                          "assets/images/bg1.jpg",
                          width: double.infinity,
                          height: 120,
                          fit: BoxFit.cover,
                        ),

                        Container(
                          width: double.infinity,
                          height: 120,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(.7),
                              ],
                            ),
                          ),
                        ),

                        const Positioned(
                          bottom: 10,
                          child: Text(
                            "PRABU GYM",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "PERSONAL TRAINER",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 3),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "INFORMASI PT",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  trainerCard(
                    image: "assets/images/pt1.webp",
                    name: "JOHN",
                    specialty: "UPPERBODY • LOWERBODY",
                    schedule:
                        "Monday - Friday : 09.00 - 18.00\nSaturday : 09.00 - 15.00",
                  ),

                  trainerCard(
                    image: "assets/images/pt2.jpg",
                    name: "BELAMIN",
                    specialty: "CARDIO",
                    schedule:
                        "Monday - Friday : 08.00 - 17.00\nSunday : 09.00 - 13.00",
                  ),

                  trainerCard(
                    image: "assets/images/pt3.webp",
                    name: "VIONA",
                    specialty: "PILATES • YOGA",
                    schedule:
                        "Monday - Friday : 10.00 - 18.00\nSaturday : 08.00 - 14.00",
                  ),

                  trainerCard(
                    image: "assets/images/pt4.png",
                    name: "MIA",
                    specialty: "UPPERBODY • LOWERBODY",
                    schedule:
                        "Monday - Friday : 09.00 - 18.00\nSunday : 09.00 - 12.00",
                  ),

                  trainerCard(
                    image: "assets/images/pt5.jpg",
                    name: "RACHEL",
                    specialty: "LOWERBODY • CARDIO",
                    schedule:
                        "Monday - Friday : 07.00 - 16.00\nSaturday : 08.00 - 13.00",
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: 150,
                    height: 38,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff5A4343),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "BACK",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget trainerCard({
    required String image,
    required String name,
    required String specialty,
    required String schedule,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(.35),
        border: Border.all(color: Colors.white70),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundImage: AssetImage(image),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),

                Text(
                  specialty,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          SizedBox(
            width: 110,
            child: Text(
              schedule,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 9,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}