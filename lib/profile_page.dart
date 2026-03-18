import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Colors based on your mockup
    const Color primaryTeal = Color(0xFF1B4F6D);
    const Color primaryYellow = Color(0xFFF0C522);
    const Color lightPeach = Color(0xFFFFDAB9);
    const Color textColor = Color(0xFF1C3A53);

    return Scaffold(
      backgroundColor: primaryTeal,
      body: SafeArea(
        child: Column(
          children: [
            // --- Custom Header Bar ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  const Icon(Icons.menu, color: Colors.white),
                  const SizedBox(width: 15),
                  // Small Logo
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: primaryYellow,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Image.asset(
                      'assets/logo.png',
                      height: 18,
                      width: 18,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "សៀមរាប បណ្ណាល័យ",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "SIEM REAP BANNALAY",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 8,
                          letterSpacing: 1.1,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Icon(Icons.notifications_none, color: Colors.white),
                  const SizedBox(width: 12),
                  const CircleAvatar(
                    radius: 14,
                    backgroundColor: lightPeach,
                    child: Icon(Icons.person, size: 18, color: Colors.white),
                  ),
                ],
              ),
            ),

            // --- Profile Header ---
            const SizedBox(height: 25),
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: lightPeach,
                  child: Icon(Icons.person, size: 60, color: Colors.white),
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: primaryYellow,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.edit, size: 14, color: textColor),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              "Amin",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Text(
              "Senior Librarian",
              style: TextStyle(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 30),

            // --- Settings List (White Card) ---
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 30,
                  ),
                  child: Column(
                    children: [
                      _buildSettingsItem(Icons.person_outline, "Edit Profile"),
                      _buildSettingsItem(Icons.lock_outline, "Change Password"),
                      _buildSettingsItem(
                        Icons.notifications_none,
                        "Notification Settings",
                      ),
                      _buildSettingsItem(
                        Icons.language,
                        "Language",
                        trailingText: "ENGLISH",
                      ),
                      _buildSettingsItem(Icons.help_outline, "Help & Support"),

                      const SizedBox(height: 20),

                      // Log Out Button
                      TextButton.icon(
                        onPressed: () {
                          Navigator.pop(context); // Go back to login
                        },
                        icon: const Icon(Icons.logout, color: Colors.red),
                        label: const Text(
                          "Log Out",
                          style: TextStyle(
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      // --- Bottom Navigation Bar ---
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: primaryTeal,
        selectedItemColor: primaryYellow,
        unselectedItemColor: Colors.white54,
        currentIndex: 4, // "Settings" is selected
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Dashboard",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_outlined),
            label: "Inventory",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.people_outline),
            label: "Members",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event_note),
            label: "Events",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: "Settings",
          ),
        ],
      ),
    );
  }

  // Helper widget for settings rows
  Widget _buildSettingsItem(
    IconData icon,
    String title, {
    String? trailingText,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF1B4F6D)),
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1C3A53),
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (trailingText != null)
              Text(
                trailingText,
                style: const TextStyle(color: Colors.grey, fontSize: 10),
              ),
            const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }
}
