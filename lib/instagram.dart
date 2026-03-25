import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Instagram extends StatelessWidget {
  const Instagram({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        leading: Icon(CupertinoIcons.camera),
        title: Text("instagram", style: TextStyle(fontStyle: FontStyle.italic)),
        actions: [
          Icon(CupertinoIcons.tv),
          SizedBox(width: 16.0),
          Icon(Icons.send),
          SizedBox(width: 16.0),
        ],
      ),
      body: Column(
        children: [
          Column(
            children: [
              Column(
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),

                        child: Row(
                          spacing: 20,
                          children: [
                            Column(
                              children: [
                                Container(
                                  height: 100,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage(
                                        "assets/images/rasm.image.jpg",
                                      ),
                                    ),
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.pink,
                                      width: 5,
                                    ),
                                  ),
                                ),
                                Text("john"),
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  height: 100,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage("assets/images/i.webp"),
                                    ),
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.pink,
                                      width: 5,
                                    ),
                                  ),
                                ),
                                Text("john"),
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  height: 100,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage("assets/images/i.webp"),
                                    ),
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.pink,
                                      width: 5,
                                    ),
                                  ),
                                ),
                                Text("john"),
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  height: 100,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage("assets/images/i.webp"),
                                    ),
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: Colors.pink,
                                      width: 5,
                                    ),
                                  ),
                                ),
                                Text("john"),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Divider(color: Colors.grey, thickness: 1),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          children: [
                            Container(
                              height: 40.0,
                              width: 40.0,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                  image: AssetImage(
                                    "assets/images/rasm.image.jpg",
                                  ),
                                ),
                              ),
                            ),

                            Column(
                              children: [Text("john"), Text("john, holly")],
                            ),
                            Spacer(),
                            Icon(Icons.more_horiz),
                          ],
                        ),
                      ),
                      Image(
                        image: AssetImage("assets/images/i.webp"),
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Row(
                          spacing: 20,
                          children: [
                            Icon(Icons.favorite_border),

                            Icon(Icons.chat_bubble_outline),

                            Icon(Icons.send),
                            Spacer(),
                            Icon(Icons.more_horiz, color: Colors.blue),
                            Spacer(flex: 2),
                            Icon(Icons.bookmark_border),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Container(
                      height: 20,
                      width: 20,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage("assets/images/rasm.jpg"),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Text("liked by Craig_love and 44,686 others"),
                  ],
                ),
              ),
            ],
          ),
          Column(
            children: [
              Text(
                "The game in Japan was amazing and i want to share some photos",
              ),
            ],
          ),
        ],
      ),
    );
  }
}
