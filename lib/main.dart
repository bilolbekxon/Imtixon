import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 31, 30, 30),

      drawer: buildInstagramDrawer(),

      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 31, 30, 30),
        iconTheme: const IconThemeData(color: Colors.white),
        title: Container(
          width: 150,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFF3A3A4A),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const TextField(
            style: TextStyle(color: Colors.white),
            decoration: InputDecoration(
              icon: Icon(Icons.search, color: Colors.white54),
              hintText: "Search",
              hintStyle: TextStyle(color: Colors.white54),
              border: InputBorder.none,
            ),
          ),
        ),
        actions: [
          Stack(
            children: const [
              Icon(CupertinoIcons.bell, color: Colors.white, size: 25),
              Positioned(
                child: Icon(
                  Icons.fiber_manual_record,
                  size: 10,
                  color: Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(width: 5),
          Stack(
            children: const [
              Icon(CupertinoIcons.paperplane, color: Colors.white, size: 25),
              Positioned(
                child: Icon(
                  Icons.fiber_manual_record,
                  size: 10,
                  color: Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF6A5E), Color(0xFFFFB54C)],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.add_circle_outline, color: Colors.white, size: 18),
                SizedBox(width: 6),
                Text(
                  "Add photo",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),

      body: getBodyContent(),
    );
  }

  // BODY CONTENT
  Widget getBodyContent() {
    switch (selectedIndex) {
      case 0:
        return feedContent();
      default:
        return feedContent();
    }
  }

  // FEED CONTENT + STORIES
  Widget feedContent() {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 30),

          // Stories header
          Row(
            children: const [
              SizedBox(width: 15),
              Text(
                "Stories",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              Spacer(),
              Icon(Icons.play_circle_outline, color: Colors.grey),
              SizedBox(width: 6),
              Text(
                "Watch all",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 15),
            ],
          ),

          const SizedBox(height: 15),

          // STORIES
          SizedBox(
            height: 95,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 15),
              children: [
                buildAddStory(),
                buildStory("https://i.pravatar.cc/200?img=21"),
                buildStory("https://i.pravatar.cc/200?img=17"),
                buildStory("https://i.pravatar.cc/200?img=32"),
                buildStory("https://i.pravatar.cc/200?img=14"),
                buildStory("https://i.pravatar.cc/200?img=9"),
                buildStory("https://i.pravatar.cc/200?img=36"),
                buildStory("https://i.pravatar.cc/200?img=21"),
                buildStory("https://i.pravatar.cc/200?img=17"),
                buildStory("https://i.pravatar.cc/200?img=32"),
                buildStory("https://i.pravatar.cc/200?img=14"),
                buildStory("https://i.pravatar.cc/200?img=9"),
                buildStory("https://i.pravatar.cc/200?img=36"),
              ],
            ),
          ),

          Row(
            children: [
              SizedBox(width: 15),
              Text(
                "Feed",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Colors.white,
                ),
              ),
              Spacer(),
              Text(
                "Latest",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              SizedBox(width: 10),
              Text(
                "Popular",
                style: TextStyle(
                  color: Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          SizedBox(height: 10),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  children: [
                    Container(
                      height: 150,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 115,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://upload.wikimedia.org/wikipedia/commons/thumb/2/29/Himalayas%2C_Ama_Dablam%2C_Nepal.jpg/1200px-Himalayas%2C_Ama_Dablam%2C_Nepal.jpg",
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              SizedBox(width: 5),
                              CircleAvatar(
                                radius: 12,
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/200?img=21",
                                ),
                              ),
                              SizedBox(width: 30),
                              Icon(
                                Icons.favorite_outline,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "120",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.message,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text("97", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 250,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 215,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://www.atlasandboots.com/wp-content/uploads/2021/12/most-beautiful-mountains-in-america-grand-teton.jpg",
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              SizedBox(width: 5),
                              CircleAvatar(
                                radius: 12,
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/200?img=17",
                                ),
                              ),
                              SizedBox(width: 30),
                              Icon(
                                Icons.favorite_outline,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "120",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.message,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text("97", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 185,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://res.cloudinary.com/aenetworks/image/upload/c_fill,ar_2,w_3840,h_1920,g_auto/dpr_auto/f_auto/q_auto:eco/v1/topic-golden-gate-bridge-gettyimages-177770941?_a=BAVAZGID0",
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              SizedBox(width: 5),
                              CircleAvatar(
                                radius: 12,
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/200?img=32",
                                ),
                              ),
                              SizedBox(width: 30),
                              Icon(
                                Icons.favorite_outline,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "120",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.message,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text("97", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 185,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://www.datocms-assets.com/132613/1725458530-leuser-109-media.jpg?auto=format&fit=crop&crop=focalpoint&fp-x=0.5&fp-y=0.5&ar=16:9&w=2700&h=1519",
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              SizedBox(width: 5),
                              CircleAvatar(
                                radius: 12,
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/200?img=21",
                                ),
                              ),
                              SizedBox(width: 30),
                              Icon(
                                Icons.favorite_outline,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "120",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.message,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text("97", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),

              SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 120,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 85,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://upload.wikimedia.org/wikipedia/commons/thumb/2/29/Himalayas%2C_Ama_Dablam%2C_Nepal.jpg/1200px-Himalayas%2C_Ama_Dablam%2C_Nepal.jpg",
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              SizedBox(width: 5),
                              CircleAvatar(
                                radius: 12,
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/200?img=21",
                                ),
                              ),
                              SizedBox(width: 30),
                              Icon(
                                Icons.favorite_outline,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "120",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.message,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text("97", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 200,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 165,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://www.atlasandboots.com/wp-content/uploads/2021/12/most-beautiful-mountains-in-america-grand-teton.jpg",
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              SizedBox(width: 5),
                              CircleAvatar(
                                radius: 12,
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/200?img=17",
                                ),
                              ),
                              SizedBox(width: 30),
                              Icon(
                                Icons.favorite_outline,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "120",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.message,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text("97", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 185,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 150,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://res.cloudinary.com/aenetworks/image/upload/c_fill,ar_2,w_3840,h_1920,g_auto/dpr_auto/f_auto/q_auto:eco/v1/topic-golden-gate-bridge-gettyimages-177770941?_a=BAVAZGID0",
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              SizedBox(width: 5),
                              CircleAvatar(
                                radius: 12,
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/200?img=32",
                                ),
                              ),
                              SizedBox(width: 30),
                              Icon(
                                Icons.favorite_outline,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "120",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.message,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text("97", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                    Container(
                      height: 200,
                      width: 150,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          Container(
                            height: 165,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(15),
                                topRight: Radius.circular(15),
                              ),
                              image: DecorationImage(
                                image: NetworkImage(
                                  "https://www.datocms-assets.com/132613/1725458530-leuser-109-media.jpg?auto=format&fit=crop&crop=focalpoint&fp-x=0.5&fp-y=0.5&ar=16:9&w=2700&h=1519",
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          SizedBox(height: 5),
                          Row(
                            children: [
                              SizedBox(width: 5),
                              CircleAvatar(
                                radius: 12,
                                backgroundImage: NetworkImage(
                                  "https://i.pravatar.cc/200?img=21",
                                ),
                              ),
                              SizedBox(width: 30),
                              Icon(
                                Icons.favorite_outline,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text(
                                "120",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.message,
                                color: Colors.white,
                                size: 15,
                              ),
                              SizedBox(width: 4),
                              Text("97", style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // STORY CIRCLE
  Widget buildStory(String image) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Container(
        padding: const EdgeInsets.all(2.5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [Color(0xFFFF6A5E), Color(0xFFFFB54C)],
          ),
        ),
        child: CircleAvatar(
          radius: 33,
          backgroundColor: Colors.black,
          child: CircleAvatar(radius: 31, backgroundImage: NetworkImage(image)),
        ),
      ),
    );
  }

  // ADD STORY
  Widget buildAddStory() {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: CircleAvatar(
        radius: 35,
        backgroundColor: const Color(0xFF4D4B5A),
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }

  // DRAWER
  Drawer buildInstagramDrawer() {
    return Drawer(
      backgroundColor: const Color(0xFF3A3A4A),
      child: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  "https://upload.wikimedia.org/wikipedia/commons/thumb/e/e7/Instagram_logo_2016.svg/1200px-Instagram_logo_2016.svg.png",
                  height: 50,
                  width: 50,
                ),
                const SizedBox(width: 10),
                const Text(
                  "Instagram",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const CircleAvatar(
              radius: 45,
              backgroundImage: NetworkImage(
                "https://upload.wikimedia.org/wikipedia/commons/thumb/e/e7/Instagram_logo_2016.svg/1200px-Instagram_logo_2016.svg.png",
              ),
            ),
            const SizedBox(height: 15),
            const Text(
              "Instagram",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Text(
              "@instagram",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                drawerStat("46", "Posts"),
                drawerStat("2.8k", "Foll"),
                drawerStat("458", "Null"),
              ],
            ),
            const SizedBox(height: 25),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Divider(color: Colors.white24),
            ),
            const SizedBox(height: 10),
            drawerItem(Icons.grid_view_rounded, "Feed", 0),
            drawerItem(Icons.search, "Explore", 1),
            drawerItem(Icons.notifications_none, "Notifications", 2),
            drawerItem(Icons.send_outlined, "Direct", 3),
            drawerItem(Icons.bar_chart_outlined, "Stats", 4),
            drawerItem(Icons.settings, "Settings", 5),
          ],
        ),
      ),
    );
  }

  // Drawer item
  Widget drawerItem(IconData icon, String text, int index) {
    final bool isSelected = selectedIndex == index;

    return ListTile(
      leading: Icon(icon, color: isSelected ? Colors.red : Colors.white70),
      title: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.red : Colors.white,
          fontSize: 16,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
    );
  }

  // Drawer stats
  Widget drawerStat(String count, String label) {
    return Column(
      children: [
        Text(count, style: const TextStyle(color: Colors.white, fontSize: 16)),
        Text(label, style: const TextStyle(color: Colors.white54)),
      ],
    );
  }
}
