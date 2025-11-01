import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const AdminDashboardApp());
}

class AdminDashboardApp extends StatelessWidget {
  const AdminDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ElectroPortal - Admin',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        textTheme: GoogleFonts.poppinsTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFF3F6FA),
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const double sidebarWidth = 280;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: sidebarWidth,
            color: const Color(0xFF24343F),
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const SizedBox(width: 8),
                    CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white.withOpacity(0.04),
                      child: const Icon(Icons.speed, color: Colors.white),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      'ElectroPortal',
                      style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    )
                  ],
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      _SidebarItem(icon: Icons.dashboard, label: 'Dashboard', active: true),
                      _SidebarItem(icon: Icons.photo_size_select_large, label: 'Banner Management'),
                      _SidebarItem(icon: Icons.ad_units, label: 'Ads Management'),
                      _SidebarItem(icon: Icons.local_mall, label: 'Product Management'),
                      _SidebarItem(icon: Icons.inventory, label: 'Inventory'),
                      const Divider(color: Colors.white12, height: 32),
                      _SidebarItem(icon: Icons.receipt_long, label: 'Manage Orders'),
                      _SidebarItem(icon: Icons.storefront, label: 'Manager Vendor Product'),
                      _SidebarItem(icon: Icons.mail_outline, label: 'Contact Queries'),
                      _SidebarItem(icon: Icons.people, label: 'Registered Users'),
                      _SidebarItem(icon: Icons.help_outline, label: 'FAQs Management'),
                      _SidebarItem(icon: Icons.call, label: 'Contact Info'),
                      _SidebarItem(icon: Icons.notifications, label: 'Subscribers'),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Main content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                children: [
                  // Top bar (right side)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 12),
                        child: const CircleAvatar(
                          backgroundColor: Color(0xFF2E89FF),
                          child: Text('A', style: TextStyle(color: Colors.white)),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Admin', style: TextStyle(fontWeight: FontWeight.w600)),
                          Text('Administrator', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 12),

                  // Top stat cards
                  Wrap(
                    spacing: 16,
                    runSpacing: 12,
                    children: [
                      _StatCard(title: 'Total Sales', value: '₹124,069', subtitle: '12% from last week', color: const Color(0xFFE7FBF0), icon: Icons.attach_money),
                      _StatCard(title: 'Total Orders', value: '19', subtitle: '8% from last week', color: const Color(0xFFEAF3FF), icon: Icons.shopping_cart),
                      _StatCard(title: 'Total Products', value: '23', subtitle: '5% from last week', color: const Color(0xFFF6EEFF), icon: Icons.grid_view),
                      _StatCard(title: 'Total Customers', value: '7', subtitle: '15% from last week', color: const Color(0xFFFFF0E6), icon: Icons.person),
                    ],
                  ),

                  const SizedBox(height: 18),

                  // Main charts & lists row
                  LayoutBuilder(builder: (context, constraints) {
                    final isNarrow = constraints.maxWidth < 1100;
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Left big column (charts, recent orders)
                        Expanded(
                          flex: 2,
                          child: Column(
                            children: [
                              // Sales performance card
                              _CardContainer(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('Sales Performance', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                                        Row(
                                          children: [
                                            ElevatedButton(
                                              style: ElevatedButton.styleFrom(
                                                  elevation: 0,
                                                  backgroundColor: Colors.white,
                                                  foregroundColor: Colors.black),
                                              onPressed: () {},
                                              child: const Text('Weekly'),
                                            ),
                                            const SizedBox(width: 6),
                                            TextButton(onPressed: () {}, child: const Text('Monthly')),
                                            const SizedBox(width: 6),
                                            TextButton(onPressed: () {}, child: const Text('Yearly')),
                                          ],
                                        )
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    SizedBox(
                                      height: 300,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 6.0),
                                        child: SalesLineChart(),
                                      ),
                                    )
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              // Recent orders card
                              _CardContainer(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('Recent Orders', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                                        TextButton(onPressed: () {}, child: const Text('View all'))
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    RecentOrdersTable(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 18),

                        // Right column (pie + top products)
                        SizedBox(
                          width: isNarrow ? 380 : 420,
                          child: Column(
                            children: [
                              _CardContainer(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Sales by Category', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                                    const SizedBox(height: 8),
                                    SizedBox(
                                      height: 260,
                                      child: Center(child: CategoryDonutChart()),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),
                              _CardContainer(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text('Top Selling Products', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.w600)),
                                        TextButton(onPressed: () {}, child: const Text('View all'))
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    TopSellingProductsList()
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

/// Small sidebar item widget
class _SidebarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  const _SidebarItem({required this.icon, required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF2E89FF) : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        leading: Icon(icon, color: active ? Colors.white : Colors.white70),
        title: Text(label, style: TextStyle(color: active ? Colors.white : Colors.white70)),
        dense: true,
        onTap: () {},
      ),
    );
  }
}

/// Reusable stat card used at top
class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final Color color;
  final IconData icon;
  const _StatCard({required this.title, required this.value, required this.subtitle, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Color(0x12000000), blurRadius: 8, offset: Offset(0, 6))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: Colors.white.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, size: 22, color: Colors.black87),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, color: Colors.black54)),
                const SizedBox(height: 6),
                Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.green)),
              ],
            ),
          )
        ],
      ),
    );
  }
}

/// A rounded card container used to wrap content
class _CardContainer extends StatelessWidget {
  final Widget child;
  const _CardContainer({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Color(0x10000000), blurRadius: 10, offset: Offset(0, 6))],
      ),
      child: child,
    );
  }
}

/// Sales Line Chart with sample points
class SalesLineChart extends StatelessWidget {
  SalesLineChart({super.key});

  final List<FlSpot> spots = [
    FlSpot(0, 100),
    FlSpot(1, 2000),
    FlSpot(2, 3000),
    FlSpot(3, 1500),
    FlSpot(4, 4000),
    FlSpot(5, 4200),
    FlSpot(6, 8000),
    FlSpot(7, 24000),
    FlSpot(8, 14000),
    FlSpot(9, 500),
    FlSpot(10, 4500),
    FlSpot(11, 8000),
    FlSpot(12, 38000),
  ];

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: 5000,
          getDrawingHorizontalLine: (v) => FlLine(color: Colors.grey.withOpacity(0.12), strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 28,
              interval: 2,
              getTitlesWidget: (value, meta) {
                final labels = ['Apr 19','Apr 21','Apr 28','Apr 29','May 9','May 10','May 11','May 13','May 14','May 18','May 19','May 24',''];
                int i = value.toInt();
                if (i >= 0 && i < labels.length) {
                  return Text(labels[i], style: const TextStyle(fontSize: 10, color: Colors.black54));
                }
                return const Text('');
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, interval: 5000, getTitlesWidget: (value, meta) {
              return Text(value.toInt().toString(), style: const TextStyle(fontSize: 10, color: Colors.black45));
            }),
          ),
        ),
        borderData: FlBorderData(show: false),
        minX: 0,
        maxX: 12,
        minY: 0,
        maxY: 40000,
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            color: const Color(0xFF5A4DFF),
            barWidth: 3.5,
            belowBarData: BarAreaData(show: true, color: const Color(0xFF5A4DFF).withOpacity(0.08)),
          ),
        ],
      ),
    );
  }
}

/// Category donut chart
class CategoryDonutChart extends StatelessWidget {
  const CategoryDonutChart({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = [
      PieChartSectionData(value: 45, title: '', radius: 60, color: const Color(0xFF5A4DFF)),
      PieChartSectionData(value: 30, title: '', radius: 50, color: const Color(0xFF9B5CFF)),
      PieChartSectionData(value: 15, title: '', radius: 45, color: const Color(0xFF00C389)),
      PieChartSectionData(value: 10, title: '', radius: 40, color: const Color(0xFFFFA200)),
    ];

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              centerSpaceRadius: 40,
              sectionsSpace: 3,
              startDegreeOffset: -90,
              sections: sections,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 12,
          children: [
            _LegendDot(label: 'Electronics 45%', color: const Color(0xFF5A4DFF)),
            _LegendDot(label: 'Clothing 30%', color: const Color(0xFF9B5CFF)),
            _LegendDot(label: 'Home 15%', color: const Color(0xFF00C389)),
            _LegendDot(label: 'Other 10%', color: const Color(0xFFFFA200)),
          ],
        )
      ],
    );
  }
}

/// Small legend item for the pie
class _LegendDot extends StatelessWidget {
  final String label;
  final Color color;
  const _LegendDot({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 12, height: 12, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}

/// Simple recent orders table using static data
class RecentOrdersTable extends StatelessWidget {
  final List<Order> orders = [
    Order(id: '#683174d4', customer: 'Chandan Pandit', date: 'May 24, 2025', amount: '₹5,929', status: 'Delivered'),
    Order(id: '#68315fb4', customer: 'Chandan Pandit', date: 'May 24, 2025', amount: '₹31,429', status: 'Shipped'),
    Order(id: '#6830286c', customer: 'Chandan Pandit', date: 'May 23, 2025', amount: '₹5,929', status: 'Shipped'),
    Order(id: '#68301cf8', customer: 'Chandan Pandit', date: 'May 23, 2025', amount: '₹5,929', status: 'Delivered'),
    Order(id: '#682adb19', customer: 'Chandan Pandit', date: 'May 19, 2025', amount: '₹6,680', status: 'Delivered'),
  ];

  RecentOrdersTable({super.key});

  @override
  Widget build(BuildContext context) {
    return DataTable(
      headingRowHeight: 36,
      dataRowHeight: 60,
      columnSpacing: 20,
      headingTextStyle: TextStyle(color: Colors.black54, fontWeight: FontWeight.w600),
      columns: const [
        DataColumn(label: Text('ORDER ID')),
        DataColumn(label: Text('CUSTOMER')),
        DataColumn(label: Text('DATE')),
        DataColumn(label: Text('AMOUNT')),
        DataColumn(label: Text('STATUS')),
      ],
      rows: orders.map((o) {
        Color statusColor;
        if (o.status == 'Delivered') statusColor = const Color(0xFFDFF7E7);
        else if (o.status == 'Shipped') statusColor = const Color(0xFFE9EAFE);
        else statusColor = Colors.grey;
        return DataRow(cells: [
          DataCell(Text(o.id, style: const TextStyle(fontWeight: FontWeight.w600))),
          DataCell(Text(o.customer)),
          DataCell(Text(o.date)),
          DataCell(Text(o.amount, style: const TextStyle(fontWeight: FontWeight.w700))),
          DataCell(Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: statusColor, borderRadius: BorderRadius.circular(20)),
            child: Text(o.status, style: TextStyle(color: Colors.black87)),
          )),
        ]);
      }).toList(),
    );
  }
}

/// Top selling products list
class TopSellingProductsList extends StatelessWidget {
  TopSellingProductsList({super.key});

  final List<Product> products = [
    Product(rank: 1, title: 'Protection Plan for MacBook Air ...', price: '₹250', category: 'Accessories, Laptops & Computers'),
    Product(rank: 2, title: 'Pendrive USB 3.0 Flash 64 GB', price: '₹110', category: 'Accessories, Bluetooth Speakers'),
    Product(rank: 3, title: 'Notebook Black Spire V Nitro V...', price: '₹1,999', category: 'Smart Phones & Tablets'),
    Product(rank: 4, title: 'Notebook Widescreen Z51-70 4...', price: '₹1,100', category: 'Smart Phones & Tablets'),
    Product(rank: 5, title: 'Notebook Purple G752VT-T700...', price: '₹2,780', category: 'Smart Phones & Tablets'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: products.map((p) {
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: const Color(0xFFEEEEEE)),
            boxShadow: const [BoxShadow(color: Color(0x05000000), blurRadius: 4, offset: Offset(0, 2))],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 16,
                backgroundColor: const Color(0xFF5A4DFF).withOpacity(0.14),
                child: Text(
                  p.rank.toString(),
                  style: const TextStyle(color: Color(0xFF5A4DFF), fontWeight: FontWeight.w800),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text(p.category, style: const TextStyle(color: Colors.black54, fontSize: 12)),
                ]),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [Text(p.price, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 6), Text('0 sold', style: TextStyle(color: Colors.black45, fontSize: 12))],
              )
            ],
          ),
        );
      }).toList(),
    );
  }
}

/// Simple models
class Order {
  final String id;
  final String customer;
  final String date;
  final String amount;
  final String status;

  Order({required this.id, required this.customer, required this.date, required this.amount, required this.status});
}

class Product {
  final int rank;
  final String title;
  final String price;
  final String category;
  Product({required this.rank, required this.title, required this.price, required this.category});
}
