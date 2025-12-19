import 'package:flutter/material.dart';
import 'profile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Dummy data to represent your added goals
  // We will replace this with real database data later
  final List<String> _goals = List.generate(12, (index) => "Goal ${index + 1}");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      
      // --- Top App Bar Area (Hamburger Menu) ---
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black, size: 30),
            onPressed: () {
              // TODO: OnPressed - Open Side Drawer / Settings Menu
              print("Hamburger Menu Clicked: Open Settings/Side Drawer");
            },
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Profile Section ---
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              children: [
                // profile picture 
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                  child: const Icon(Icons.person, size: 40, color: Colors.grey),
                ),
                const SizedBox(width: 20),

                // name & bio
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Your Name",
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "Goal/Habit enthusiast.", 
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 8),
                      // Mini Stats (Optional, matches Instagram vibe)
                      const Row(
                        children: [
                          Text("12 Goals", style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(width: 15),
                          Text("5 Completed", style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 30),
          
          // Divider Line
          const Divider(thickness: 1, color: Colors.grey),

          // ---  The Goal Grid (4 Columns) ---
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                itemCount: _goals.length, // Number of items
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4, // <-- EXACTLY 4 COLUMNS as requested
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.0, // Makes them perfect squares
                ),
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      // TODO: OnPressed - Navigate to Goal Detail View (Scene 4/5)
                      print("Goal Cell Clicked: Open details for ${_goals[index]}");
                    },
                    onLongPress: () {
                      // TODO: OnLongPressed - Show quick edit or delete options
                      print("Goal Cell Long Pressed: Quick actions for ${_goals[index]}");
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: Colors.black, width: 1.5),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 2,
                            offset: const Offset(2, 2),
                          )
                        ]
                      ),
                      // Placeholder for Goal Icon or Initial
                      child: const Center(
                        child: Icon(Icons.star_border, size: 20, color: Colors.grey),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),

      // --- Bottom Navigation ---
      bottomNavigationBar: Container(
        height: 80,
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Colors.grey, width: 0.5)),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Left: Shaded/Home Icon
            IconButton(
              icon: const Icon(Icons.grid_view_rounded, size: 32, color: Colors.black54), // Shaded look
              onPressed: () {
                 // TODO: OnPressed - Go to Home/Dashboard (Current Page)
                 print("Footer Home Clicked");
              },
            ),

            // Middle: Add Button (+)
            Container(
              decoration: BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, 5))
                ]
              ),
              child: IconButton(
                icon: const Icon(Icons.add, size: 32, color: Colors.white),
                onPressed: () {
                  // TODO: OnPressed - Open 'Add New Goal' Form (Scenario 5)
                  print("Footer Add Clicked: Open Add Goal Form");
                },
              ),
            ),

            // Right: Profile Icon
            IconButton(
              icon: const Icon(Icons.person_outline, size: 32, color: Colors.black),
              onPressed: () {
                // TODO: OnPressed - Navigate to User Profile Settings
                print("Footer Profile Clicked");
                Navigator.push(context, MaterialPageRoute(builder: (context) => ProfileScreen()));
              },
            ),
          ],
        ),
      ),
    );
  }
}