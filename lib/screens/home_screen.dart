// ...existing code...
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    Center(child: Text('Home')),
    Center(child: Text('Search')),
    Center(child: Text('Bookings')),
    Center(child: Text('Profile')),
  ];

  @override
  Widget build(BuildContext context) {
    const headerHeight = 420.0;
    const searchBarHeight = 56.0;

    return Scaffold(
      backgroundColor: Colors.grey[100],
      bottomNavigationBar: CurvedNavigationBar(
        index: _currentIndex,
        height: 60.0,
        backgroundColor: Colors.transparent,
        color: Colors.white,
        buttonBackgroundColor: Colors.blueAccent,
        animationDuration: Duration(milliseconds: 300),
        items: <Widget>[
          Icon(Icons.home, size: 30),
          Icon(Icons.search, size: 30),
          Icon(Icons.calendar_today, size: 30),
          Icon(Icons.person, size: 30),
        ],
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Top section with curved header and search bar placed ON TOP of the header image
            SizedBox(
              height: headerHeight,
              child: Stack(
                children: [
                  // Curved header background (image)
                  ClipPath(
                    clipper: CurvedHeaderClipper(),
                    child: Container(
                      height: headerHeight,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/background.jpg'),
                          fit: BoxFit.cover,
                          colorFilter: ColorFilter.mode(
                            Colors.black.withOpacity(0.28),
                            BlendMode.darken,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Header content
                  Positioned(
                    top: 50,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundImage: AssetImage('images/profile.jpg'),
                            ),
                            SizedBox(width: 10),
                            Text(
                              'Cairo',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 80),
                        Text(
                          'Organize your trip with us',
                          style: TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Icon(Icons.date_range, color: Colors.white),
                            SizedBox(width: 5),
                            Text(
                              '7 - 21 Oct',
                              style: TextStyle(color: Colors.white),
                            ),
                            Spacer(),
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text('14 days'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // SEARCH BAR placed ON TOP of the header image (inside the curved area)
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 70, // inside the image/header area
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30),
                      child: BackdropFilter(
                        filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                        child: Container(
                          height: searchBarHeight,
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(
                              0.08,
                            ), // translucent so it takes image color
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(
                              color: Colors.white.withOpacity(0.06),
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.search, color: Colors.white70),
                              SizedBox(width: 12),
                              Expanded(
                                child: TextField(
                                  style: TextStyle(color: Colors.white),
                                  decoration: InputDecoration(
                                    hintText: 'Where to? Anywhere • Any week',
                                    hintStyle: TextStyle(
                                      color: Colors.white70.withOpacity(0.9),
                                    ),
                                    border: InputBorder.none,
                                    isCollapsed: true,
                                  ),
                                ),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: Icon(Icons.tune, color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Give space for the overlapping search bar
            SizedBox(height: searchBarHeight / 2 + 12),

            // Rest of page content
            _buildRecommendedSection(),
            SizedBox(height: 40),
            // Optionally show selected page content when using bottom nav
            // Expanded area is not usable inside SingleChildScrollView; keep pages simple or refactor to IndexedStack if needed
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: _pages[_currentIndex],
            ),
            SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBarContent() {
    return Row(
      children: [
        const SizedBox(width: 16),
        Icon(Icons.search, color: Colors.white70),
        const SizedBox(width: 12),
        Expanded(
          child: TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Where to? Anywhere • Any week',
              hintStyle: TextStyle(color: Colors.white70.withOpacity(0.9)),
              border: InputBorder.none,
              isCollapsed: true,
            ),
            onSubmitted: (q) {
              // implement search action
            },
          ),
        ),
        IconButton(
          onPressed: () {
            // optional: open filter or voice search
          },
          icon: Icon(Icons.tune, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildRecommendedSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(
            'Recommended for You',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(height: 10),
        SizedBox(
          height: 160,
          child: StreamBuilder<QuerySnapshot>(
            stream: FirebaseFirestore.instance
                .collection('recommended')
                .snapshots(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) {
                return Center(child: CircularProgressIndicator());
              }

              final destinations = snapshot.data!.docs;
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: destinations.length,
                itemBuilder: (context, index) {
                  var data = destinations[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Container(
                      width: 140,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        image: DecorationImage(
                          image: NetworkImage(data['image']),
                          fit: BoxFit.cover,
                        ),
                      ),
                      alignment: Alignment.bottomLeft,
                      padding: EdgeInsets.all(10),
                      child: Text(
                        data['name'],
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

// ...existing code...
class CurvedHeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 80);
    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 80,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
