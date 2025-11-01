import 'package:flutter/material.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  bool isSidebarOpen = true;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 800;

    return Scaffold(
      drawer: isMobile
          ? Drawer(
              child: SidebarMenu(
                onItemSelected: () => Navigator.pop(context),
              ),
            )
          : null,
      appBar: AppBar(
        title: const Text('Admin Panel'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        elevation: 0,
        leading: isMobile
            ? IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => Scaffold.of(context).openDrawer(),
              )
            : null,
      ),
      body: Row(
        children: [
          if (!isMobile && isSidebarOpen)
            SizedBox(
              width: 220,
              child: SidebarMenu(
                onItemSelected: () {},
              ),
            ),
          Expanded(
            child: Container(
              color: Colors.grey.shade100,
              padding: const EdgeInsets.all(16),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth > 1200
                      ? 4
                      : constraints.maxWidth > 800
                          ? 2
                          : 1;

                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    children: const [
                      DashboardCard(
                          title: "Users", value: "1,245", icon: Icons.person),
                      DashboardCard(
                          title: "Orders",
                          value: "328",
                          icon: Icons.shopping_bag),
                      DashboardCard(
                          title: "Revenue",
                          value: "\$12,340",
                          icon: Icons.attach_money),
                      DashboardCard(
                          title: "Feedback",
                          value: "58",
                          icon: Icons.feedback_outlined),
                    ],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SidebarMenu extends StatelessWidget {
  final VoidCallback onItemSelected;

  const SidebarMenu({super.key, required this.onItemSelected});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.indigo.shade700,
      child: ListView(
        children: [
          const DrawerHeader(
            child: Text(
              "Admin Panel",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
          ),
          _menuItem(Icons.dashboard, "Dashboard", context),
          _menuItem(Icons.people, "Users", context),
          _menuItem(Icons.shopping_cart, "Orders", context),
          _menuItem(Icons.analytics, "Reports", context),
          _menuItem(Icons.settings, "Settings", context),
        ],
      ),
    );
  }

  Widget _menuItem(IconData icon, String title, BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white)),
      onTap: onItemSelected,
    );
  }
}

class DashboardCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const DashboardCard(
      {super.key, required this.title, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.indigo.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(12),
              child: Icon(icon, size: 30, color: Colors.indigo),
            ),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: TextStyle(
                        color: Colors.grey.shade600,
                        fontWeight: FontWeight.w500)),
                Text(value,
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
