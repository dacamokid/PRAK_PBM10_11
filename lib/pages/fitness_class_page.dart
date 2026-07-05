import 'package:flutter/material.dart';

class FitnessClassPage extends StatelessWidget {
  const FitnessClassPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/fp2.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(0.45),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 10,
              ),
              child: Column(
                children: [
                  /// Banner
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        Image.asset(
                          "assets/images/bgfp1.png",
                          width: double.infinity,
                          height: 170,
                          fit: BoxFit.cover,
                        ),

                        Container(
                          width: double.infinity,
                          height: 170,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(.8),
                              ],
                            ),
                          ),
                        ),

                        const Positioned(
                          bottom: 15,
                          child: Text(
                            "PRABU GYM",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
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
                      "FITNESS PLANNER",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                  ),

                  const SizedBox(height: 4),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "INFORMASI",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Expanded(
                    child: ListView(
                      children: [
                        plannerCard(
                          "MONDAY",
                          Icons.fitness_center,
                          [
                            "Upper Body",
                            "Bench Press 4 x 12",
                            "Incline Press 3 x 12",
                            "Push Up 3 x 15",
                            "Pull Up 3 x 10",
                            "Shoulder Press 3 x 12",
                          ],
                        ),

                        plannerCard(
                          "TUESDAY",
                          Icons.directions_run,
                          [
                            "Lower Body",
                            "Squat 4 x 15",
                            "Leg Press 4 x 12",
                            "Lunges 3 x 12",
                            "Calf Raises 4 x 20",
                          ],
                        ),

                        plannerCard(
                          "WEDNESDAY",
                          Icons.favorite,
                          [
                            "Cardio",
                            "Running 20 Minutes",
                            "Treadmill 30 Minutes",
                            "Jump Rope 300x",
                            "Mountain Climber 3 x 20",
                          ],
                        ),

                        plannerCard(
                          "THURSDAY",
                          Icons.sports_gymnastics,
                          [
                            "Upper Body",
                            "Bench Press 4 x 12",
                            "Incline Press 3 x 12",
                            "Bicep Curl 3 x 15",
                            "Pull Up 3 x 10",
                            "Shoulder Press 3 x 12",
                          ],
                        ),

                        plannerCard(
                          "FRIDAY",
                          Icons.star,
                          [
                            "Full Body",
                            "Burpee 3 x 15",
                            "Push Up 3 x 15",
                            "Squat 3 x 15",
                            "Sit Up 3 x 20",
                            "Plank 60 sec",
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  SizedBox(
                    width: 170,
                    height: 45,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff5A4343),
                        elevation: 5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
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
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget plannerCard(
    String day,
    IconData icon,
    List<String> exercises,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.08),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: Colors.white24,
        ),
      ),
      child: ExpansionTile(
        collapsedIconColor: Colors.white,
        iconColor: Colors.white,
        tilePadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 6,
        ),
        childrenPadding: const EdgeInsets.only(
          left: 18,
          right: 18,
          bottom: 15,
        ),
        leading: CircleAvatar(
          radius: 20,
          backgroundColor: const Color(0xff6D4C41),
          child: Icon(
            icon,
            color: Colors.white,
            size: 20,
          ),
        ),
        title: Text(
          day,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Text(
          "${exercises.length} Activities",
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 12,
          ),
        ),
        children: exercises
            .map(
              (exercise) => Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Colors.greenAccent,
                      size: 18,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        exercise,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}