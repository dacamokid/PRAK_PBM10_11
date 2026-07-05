import 'package:flutter/material.dart';
import 'membership_page.dart';

class ClassSchedulePage extends StatelessWidget {
  const ClassSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/cs2.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(.45),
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
                          "assets/images/cs1.png",
                          width: double.infinity,
                          height: 165,
                          fit: BoxFit.cover,
                        ),

                        Container(
                          width: double.infinity,
                          height: 165,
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
                          bottom: 12,
                          child: Text(
                            "PRABU GYM",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "CLASS SCHEDULE",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ),

                  const SizedBox(height: 3),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "INFORMASI",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 11,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Expanded(
                    child: Row(
                      children: [

                        Expanded(
                          child: scheduleCard(
                            "YOGA",
                            Colors.green,
                            [
                              ["Monday","07:00 AM","Viona"],
                              ["Wednesday","08:00 AM","Viona"],
                              ["Friday","07:00 AM","Viona"],
                              ["Sunday","09:00 AM","Viona"],
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: scheduleCard(
                            "ZUMBA",
                            Colors.orange,
                            [
                              ["Monday","06:00 PM","Rachel"],
                              ["Tuesday","07:00 PM","Bella"],
                              ["Thursday","06:00 PM","Rachel"],
                              ["Saturday","09:30 AM","Mia"],
                            ],
                          ),
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: scheduleCard(
                            "PILATES",
                            Colors.purple,
                            [
                              ["Tuesday","07:00 AM","Mia"],
                              ["Thursday","08:00 AM","Viona"],
                              ["Friday","06:00 PM","Mia"],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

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

                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MembershipPage(),
                          ),
                        );

                      },
                      child: const Text(
                        "NEXT",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static Widget scheduleCard(
    String title,
    Color color,
    List<List<String>> schedules,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white30,
        ),
      ),
      child: Column(
        children: [

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: color.withOpacity(.75),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Center(
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: schedules.length,
              itemBuilder: (context,index){

                return Container(
                  margin: const EdgeInsets.only(bottom:8),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(.35),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.white12,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        schedules[index][0],
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                        ),
                      ),

                      const SizedBox(height:3),

                      Row(
                        children: [

                          const Icon(
                            Icons.access_time,
                            color: Colors.white70,
                            size: 12,
                          ),

                          const SizedBox(width:4),

                          Expanded(
                            child: Text(
                              schedules[index][1],
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height:2),

                      Row(
                        children: [

                          const Icon(
                            Icons.person,
                            color: Colors.white70,
                            size: 12,
                          ),

                          const SizedBox(width:4),

                          Expanded(
                            child: Text(
                              schedules[index][2],
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),

                    ],
                  ),
                );

              },
            ),
          ),
        ],
      ),
    );
  }
}