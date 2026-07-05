import 'package:flutter/material.dart';
import 'confirmation_book_page.dart';

class MembershipPage extends StatelessWidget {
  const MembershipPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/membership_bg.png"),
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
                          "assets/images/member_banner.png",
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
                                Colors.black.withOpacity(.75),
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
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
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
                      "MEMBERSHIP",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Choose Your Membership Plan",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  Expanded(
                    child: ListView(
                      children: [
                        membershipCard(
  context,
  title: "BASIC PLAN",
  price: "Rp 150.000 / Month",
  color: Colors.green,
  benefits: const [
    "Unlimited Gym Access",
    "Locker Access",
    "Free Drinking Water",
    "1 Fitness Assessment",
  ],
),

membershipCard(
  context,
  title: "STANDARD PLAN",
  price: "Rp 250.000 / Month",
  color: Colors.blue,
  benefits: const [
    "Unlimited Gym Access",
    "All Group Classes",
    "Locker Access",
    "Free Drinking Water",
    "Body Composition Check",
  ],
),

membershipCard(
  context,
  title: "PREMIUM PLAN",
  price: "Rp 400.000 / Month",
  color: Colors.orange,
  benefits: const [
    "Unlimited Gym Access",
    "Unlimited Classes",
    "Personal Trainer (2 Sessions)",
    "Nutrition Consultation",
    "Locker",
    "Free Towel",
  ],
),

membershipCard(
  context,
  title: "VIP PLAN",
  price: "Rp 600.000 / Month",
  color: Colors.red,
  benefits: const [
    "Unlimited Gym Access",
    "Unlimited Classes",
    "Unlimited Personal Trainer",
    "Nutrition Program",
    "Private Locker",
    "VIP Lounge",
    "Free Merchandise",
  ],
),

const SizedBox(height: 20),

SizedBox(
  width: 180,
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
      ),
    ),
  ),
),

const SizedBox(height: 20),

                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget membershipCard(
  BuildContext context, {
  required String title,
  required String price,
  required Color color,
  required List<String> benefits,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 15),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(.08),
      borderRadius: BorderRadius.circular(18),
      border: Border.all(
        color: Colors.white24,
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Header
          Row(
            children: [

              CircleAvatar(
                radius: 18,
                backgroundColor: color,
                child: const Icon(
                  Icons.workspace_premium,
                  color: Colors.white,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      price,
                      style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),

                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          const Divider(
            color: Colors.white24,
          ),

          const SizedBox(height: 10),

          ...benefits.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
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
                      item,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                  ),

                ],
              ),
            ),
          ),

          const SizedBox(height: 15),

          Align(
            alignment: Alignment.centerRight,
            child: SizedBox(
              width: 110,
              height: 40,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                onPressed: () {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ConfirmationBookPage(
                        title: title,
                        price: price,
                        benefits: benefits,
                      ),
                    ),
                  );

                },
                child: const Text(
                  "BOOK",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
}