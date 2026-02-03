import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB), // Light background
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CURRENT VEHICLE',
                        style: TextStyle(
                          color: Colors.grey[500],
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Row(
                        children: [
                          Text(
                            'BMW M3 Competition',
                            style: TextStyle(
                              color: Color(0xFF1D1D1F),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.amber),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Color(0xFF2C3E50)),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Main Cards Grid
              Row(
                children: [
                  Expanded(
                    child: _buildMainCard(
                      title: 'Engine\nDiagnostic',
                      subtitle: 'Full scan engine health',
                      icon: Icons.engineering,
                      iconColor: Colors.amber,
                      onTap: () {},
                      isHighlighted: true, // For the bottom yellow border/active state if needed, though screenshot shows a yellow bar
                      showBottomBorder: true,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMainCard(
                      title: 'All System\nDiagnostic',
                      subtitle: '',
                      icon: Icons.settings_suggest, // Placeholder for gear with sparkles
                      iconColor: const Color(0xFF9BA1B2), 
                      onTap: () {},
                      badgeText: 'PRO ONLY',
                      badgeColor: Colors.amber,
                      topRightIcon: Icons.lock,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildMainCard(
                      title: 'Performance\nTest',
                      subtitle: '0-100 & Braking',
                      icon: Icons.speed,
                      iconColor: Colors.amber,
                      onTap: () {},
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildMainCard(
                      title: 'COMI Lite AI',
                      subtitle: 'AI Repair Assistant',
                      icon: Icons.smart_toy, // Placeholder for COMI logo
                      iconColor: Colors.red, // Or image
                      onTap: () {},
                      badgeText: 'LIMITED',
                      badgeColor: Colors.redAccent,
                      isComi: true,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Essential Tools Header
              Text(
                'ESSENTIAL TOOLS',
                style: TextStyle(
                  color: Colors.grey[500],
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
              const SizedBox(height: 16),

              // Essential Tools Grid
              // Using Wrap or GridView. Count is 8 slots (screenshot shows 3 rows of 3 columns, some empty?)
              // Screenshot: 
              // Row 1: I/M Readiness, Trouble Codes, Economy Fuel
              // Row 2: Dashboard HUD, Trip Record, Parking
              // Row 3: User Guide, Empty, Empty (or just User Guide)
              
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.0, // Square cards
                children: [
                  _buildToolCard('I/M Readiness', Icons.playlist_add_check_circle, Colors.amber),
                  _buildToolCard('Trouble Codes', Icons.warning_amber, Colors.amber),
                  _buildToolCard('Economy Fuel', Icons.local_gas_station, Colors.amber),
                  _buildToolCard('Dashboard\nHUD', Icons.dashboard, Colors.amber),
                  _buildToolCard('Trip Record', Icons.timeline, Colors.amber),
                  _buildToolCard('Parking', Icons.local_parking, Colors.amber),
                  _buildToolCard('User Guide', Icons.menu_book, Colors.amber),
                  // Empty container for spacing if needed or just nothing
                  Container(
                     decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      // No shadow/border for empty? Or just empty white card.
                      // Screenshot shows a white card but empty.
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 80), // Space for FAB
            ],
          ),
        ),
      ),
      floatingActionButton: Container(
        height: 64,
        width: 64,
         decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.amber,
          boxShadow: [
            BoxShadow(
              color: Colors.amber.withOpacity(0.4),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {},
          backgroundColor: Colors.transparent,
          elevation: 0,
          shape: const CircleBorder(),
          child: const Icon(Icons.bluetooth, color: Colors.white, size: 32),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: Colors.white,
        surfaceTintColor: Colors.white,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.home, 'Home', 0),
              _buildNavItem(Icons.history, 'History', 1),
              const SizedBox(width: 48), // Space for FAB
              _buildNavItem(Icons.garage, 'Garage', 2),
              _buildNavItem(Icons.person_outline, 'Profile', 3),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required VoidCallback onTap,
    String? badgeText,
    Color? badgeColor,
    IconData? topRightIcon,
    bool isHighlighted = false,
    bool showBottomBorder = false,
    bool isComi = false,
  }) {
    return Container(
      height: 160,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
             if (showBottomBorder)
               Positioned(
                 bottom: 0,
                 left: 0,
                 right: 0,
                 child: Container(
                   height: 4,
                   color: Colors.amber,
                 ),
               ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(0),
                        child: isComi 
                          ? Container(
                            width: 32, height: 32,
                            decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(4)),
                            child: const Icon(Icons.smart_toy, color: Colors.red, size: 20),
                          )
                          : Icon(icon, size: 32, color: iconColor),
                      ),
                      if (topRightIcon != null)
                        Icon(topRightIcon, size: 20, color: const Color(0xFF2C3E50)),
                      if (badgeText != null)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: badgeColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            badgeText,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Color(0xFF1D1D1F),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          height: 1.2,
                        ),
                      ),
                       if (subtitle.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: TextStyle(
                            color: Colors.grey[500],
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolCard(String title, IconData icon, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF1D1D1F),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    final isSelected = _selectedIndex == index;
    return InkWell(
      onTap: () => setState(() => _selectedIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.amber : Colors.grey[400],
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.amber : Colors.grey[400],
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
