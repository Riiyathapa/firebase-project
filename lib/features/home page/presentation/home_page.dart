import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isliked = false;
  bool isCommented = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Text(
                    "KMC",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
                  ),
                  SizedBox(height: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundImage: AssetImage(
                              "assets/images/logo.png",
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            "Admin",
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                          SizedBox(width: 7),
                          Text("15h", style: TextStyle(fontSize: 12)),
                          Spacer(),
                          Icon(Icons.more_vert_rounded),
                        ],
                      ),

                      const SizedBox(height: 14),

                      SizedBox(
                        height: 200,
                        width: double.infinity,
                        child: DecoratedBox(
                          decoration: const BoxDecoration(
                            color: Color(0xFFEFEFEF),
                            borderRadius: BorderRadius.all(Radius.circular(8)),
                          ),
                          child: Image.asset(
                            "assets/images/conference.jpg",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Row(
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() {
                                isliked = !isliked;
                              });
                            },
                            icon: Icon(
                              isliked ? Icons.favorite : Icons.favorite_border,
                              color: isliked ? Colors.red : Colors.grey,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                isCommented = !isCommented;
                              });
                            },
                            icon: Icon(
                              isCommented
                                  ? Icons.mode_comment
                                  : Icons.mode_comment_outlined,
                              color: isCommented ? Colors.blue : Colors.grey,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "KMC organized First National Conference on Sociology for Business",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text(
                        "Kabhre Multiple Campus has organized its first national conference under the title Sociology for Business ...more",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Row(
                        children: [
                          Text(
                            "View all 10 comments",
                            style: TextStyle(fontSize: 13, color: Colors.grey),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      const Row(
                        children: [
                          CircleAvatar(
                            radius: 14,
                            backgroundImage: AssetImage(
                              "assets/images/girl.jpg",
                            ),
                          ),
                          SizedBox(width: 7),
                          Text(
                            "Add a comment...",
                            style: TextStyle(
                              color: Colors.grey,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 18),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x14000000),
                          blurRadius: 8,
                          offset: Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            CircleAvatar(
                              radius: 20,
                              backgroundImage: AssetImage(
                                "assets/images/logo.png",
                              ),
                            ),
                            SizedBox(width: 10),
                            Text(
                              "Admin",
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                            SizedBox(width: 7),
                            Text("11h", style: TextStyle(fontSize: 12)),
                            Spacer(),
                            Icon(Icons.more_vert_rounded),
                          ],
                        ),

                        const SizedBox(height: 14),

                        SizedBox(
                          height: 200,
                          width: double.infinity,
                          child: DecoratedBox(
                            decoration: const BoxDecoration(
                              color: Color(0xFFEFEFEF),
                              borderRadius: BorderRadius.all(
                                Radius.circular(8),
                              ),
                            ),
                            child: Image.asset(
                              "assets/images/conference.jpg",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  isliked = !isliked;
                                });
                              },
                              icon: Icon(
                                isliked
                                    ? Icons.favorite
                                    : Icons.favorite_border,
                                color: isliked ? Colors.red : Colors.grey,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  isCommented = !isCommented;
                                });
                              },
                              icon: Icon(
                                isCommented
                                    ? Icons.mode_comment
                                    : Icons.mode_comment_outlined,
                                color: isCommented ? Colors.blue : Colors.grey,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          "KMC organized First National Conference on Sociology for Business",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          "Kabhre Multiple Campus has organized its first national conference under the title Sociology for Business ...more",
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 10),

                        const Row(
                          children: [
                            Text(
                              "View all 10 comments",
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        const Row(
                          children: [
                            CircleAvatar(
                              radius: 14,
                              backgroundImage: AssetImage(
                                "assets/images/girl.jpg",
                              ),
                            ),
                            SizedBox(width: 7),
                            Text(
                              "Add a comment...",
                              style: TextStyle(
                                color: Colors.grey,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

    );
  }
}
