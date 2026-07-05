import 'package:flutter/material.dart';

class WorkoutPage extends StatelessWidget {
  const WorkoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/bg9.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(0.35),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                child: Column(
                  children: [
                    /// Banner
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Image.asset(
                            "assets/images/bg6.jpg",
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
                                  Colors.black.withOpacity(.75),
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
                        "WORKOUT PLAN",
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
                        "Informasi Workout Plan",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 11,
                        ),
                      ),
                    ),

                    const SizedBox(height: 18),

                    buildDropdown(
                      "UPPERBODY",
                      [
                        "BENCH PRESS 4 x 12",
                        "PUSH UP 3 x 15",
                        "LATERAL PULL DOWN 4 x 10",
                        "SHOULDER PRESS 3 x 12",
                      ],
                    ),

                    const SizedBox(height: 10),

                    buildDropdown(
                      "LOWERBODY",
                      [
                        "SQUAT 4 x 15",
                        "BULGARIAN SPLIT SQUAT",
                        "CALF RAISES 4 x 20",
                        "ROMANIAN DEADLIFT 4 x 8",
                      ],
                    ),

                    const SizedBox(height: 10),

                    buildDropdown(
                      "CARDIO",
                      [
                        "TREADMILL 30 MENIT",
                        "JUMP ROPE 300X",
                      ],
                    ),

                    const SizedBox(height: 30),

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
      ),
    );
  }

  static Widget buildDropdown(String title, List<String> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade300.withOpacity(.75),
        borderRadius: BorderRadius.circular(5),
      ),
      child: ExpansionTile(
        backgroundColor: Colors.grey.shade300.withOpacity(.75),
        collapsedBackgroundColor: Colors.grey.shade300.withOpacity(.75),
        tilePadding: const EdgeInsets.symmetric(horizontal: 12),
        childrenPadding: EdgeInsets.zero,
        collapsedIconColor: Colors.black87,
        iconColor: Colors.black87,
        visualDensity: const VisualDensity(
          horizontal: 0,
          vertical: -3,
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 12,
            letterSpacing: 1,
          ),
        ),
        children: items
            .map(
              (item) => Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: Colors.black12,
                    ),
                  ),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  child: Text(
                    item,
                    style: const TextStyle(
                      color: Colors.black87,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}