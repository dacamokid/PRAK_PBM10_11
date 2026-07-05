import 'package:flutter/material.dart';

import 'fitness_class_page.dart';
import 'membership_page.dart';
import 'nutrition_page.dart';
import 'workout_page.dart';
import 'class_schedule_page.dart';
import '../services/supabase_service.dart';
import 'login_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [

          /// Background
          Positioned.fill(
            child: Image.asset(
              "assets/images/bg8.jpg",
              fit: BoxFit.cover,
            ),
          ),

          /// Layer hitam transparan
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.35),
            ),
          ),

          SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Column(
                  children: [

                    const SizedBox(height: 10),

                    /// Banner
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        alignment: Alignment.bottomCenter,
                        children: [

                          Image.asset(
                            "assets/images/bg6.jpg",
                            height: 180,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),

                          Container(
                            height: 180,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.7)
                                ],
                              ),
                            ),
                          ),

                          const Padding(
                            padding: EdgeInsets.only(bottom: 15),
                            child: Text(
                              "PRABU GYM",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 24,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),

                    const SizedBox(height: 15),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Welcome to PRABU GYM",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 5),

                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        "Informasi yang Dibutuhkan",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                    GridView(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 15,
                        mainAxisSpacing: 15,
                        childAspectRatio: .85,
                      ),
                      children: [

                        menuCard(
                          context,
                          "WORKOUT PLAN",
                          "assets/images/bg3.jpg",
                          const WorkoutPage(),
                        ),

                        menuCard(
                          context,
                          "PERSONAL TRAINER",
                          "assets/images/bg4.jpg",
                          const NutritionPage(),
                        ),

                        menuCard(
                          context,
                          "FITNESS PLANNER",
                          "assets/images/bg7.jpg",
                          const FitnessClassPage(),
                        ),

                        menuCard(
                          context,
                          "CLASS SCHEDULE",
                          "assets/images/bg5.png",
                          const ClassSchedulePage(),
                        ),

                        menuCard(
                          context,
                          "MEMBERSHIP",
                          "assets/images/bg1.jpg",
                          const MembershipPage(),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xff4C3737),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () async {

                          await SupabaseService.signOut();

                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginPage(),
                            ),
                            (route) => false,
                          );
                        },
                        child: const Text(
                          "LOGOUT",
                          style: TextStyle(
                            color: Colors.white,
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
        ],
      ),
    );
  }

  Widget menuCard(
    BuildContext context,
    String title,
    String image,
    Widget page,
  ) {
    return InkWell(
      onTap: () {

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => page,
          ),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [

            Positioned.fill(
              child: Image.asset(
                image,
                fit: BoxFit.cover,
              ),
            ),

            Positioned.fill(
              child: Container(
                color: Colors.black45,
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.all(10),
                width: double.infinity,
                color: Colors.black54,
                child: Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}