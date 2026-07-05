import 'package:flutter/material.dart';

class ConfirmationBookPage extends StatelessWidget {
  final String title;
  final String price;
  final List<String> benefits;

  const ConfirmationBookPage({
    super.key,
    required this.title,
    required this.price,
    required this.benefits,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/member_bg.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(.55),
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [

                  const SizedBox(height: 10),

                  const Text(
                    "BOOKING CONFIRMATION",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),

                  const SizedBox(height: 25),

                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(.08),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white24,
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [

                          const CircleAvatar(
                            radius: 40,
                            backgroundColor: Color(0xff5A4343),
                            child: Icon(
                              Icons.workspace_premium,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),

                          const SizedBox(height: 15),

                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 22,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            price,
                            style: const TextStyle(
                              color: Colors.orange,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 20),

                          const Divider(
                            color: Colors.white24,
                          ),

                          const SizedBox(height: 15),

                          const Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Membership Benefits",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),

                          const SizedBox(height: 15),

                          ...benefits.map(
                            (e) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                children: [

                                  const Icon(
                                    Icons.check_circle,
                                    color: Colors.greenAccent,
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: Text(
                                      e,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ),

                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          const Divider(
                            color: Colors.white24,
                          ),

                          const SizedBox(height: 10),

                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [

                              const Text(
                                "TOTAL",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),

                              Text(
                                price,
                                style: const TextStyle(
                                  color: Colors.orange,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),

                            ],
                          ),

                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(30),
                        ),
                      ),
                      icon: const Icon(Icons.check),
                      label: const Text(
                        "CONFIRM BOOKING",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.white,
                        ),
                      ),
                      onPressed: () {

                        showDialog(
                          context: context,
                          builder: (_) {

                            return AlertDialog(
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(20),
                              ),
                              title: const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 70,
                              ),
                              content: const Text(
                                "Booking Successful!\n\nThank you for joining PRABU GYM.",
                                textAlign: TextAlign.center,
                              ),
                              actions: [

                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          const Color(0xff5A4343),
                                    ),
                                    onPressed: () {

                                      Navigator.pop(context);

                                      Navigator.pop(context);

                                      Navigator.pop(context);

                                    },
                                    child: const Text(
                                      "DONE",
                                      style: TextStyle(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                )

                              ],
                            );

                          },
                        );

                      },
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
}