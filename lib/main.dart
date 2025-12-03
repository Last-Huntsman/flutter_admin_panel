import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AdminApp());
}

class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const AdminPanel(),
    );
  }
}

// --------------------------------------
//              ADMIN PANEL
// --------------------------------------

class AdminPanel extends StatelessWidget {
  const AdminPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1A1C1E),
      body: Row(
        children: const [
          _SideBar(),
          Expanded(child: _ContentArea()),
        ],
      ),
    );
  }
}
class _SideBar extends StatelessWidget {
  const _SideBar();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double sidebarWidth = screenWidth < 500 ? 180 : 250;

    return Container(
      width: sidebarWidth,
      decoration: BoxDecoration(
        color: const Color(0xFF23252A).withOpacity(0.8),
        boxShadow: const [
          BoxShadow(
            color: Colors.black45,
            blurRadius: 20,
            offset: Offset(5, 0),
          ),
        ],
      ),
      child: SingleChildScrollView(  // <-- прокрутка по вертикали
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "⚡ AdminPanel",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 40),
              _menuItem(Icons.dashboard, "Dashboard", () {
                print("Dashboard clicked");
              }),
              _menuItem(Icons.people, "Users", () {
                print("Users clicked");
              }),
              _menuItem(Icons.shopping_cart, "Orders", () {
                print("Orders clicked");
              }),
              _menuItem(Icons.bar_chart, "Analytics", () {
                print("Analytics clicked");
              }),
              _menuItem(Icons.settings, "Settings", () {
                print("Settings clicked");
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuItem(IconData icon, String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, color: Colors.white70, size: 20),
            const SizedBox(width: 12),
            Flexible(
              child: Text(
                title,
                style: const TextStyle(color: Colors.white70, fontSize: 16),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


// --------------------------------------
//              CONTENT AREA
// --------------------------------------

class _ContentArea extends StatelessWidget {
  const _ContentArea();

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      bool isNarrow = constraints.maxWidth < 1000;
      double padding = constraints.maxWidth < 600 ? 16 : 32;

      return Padding(
        padding: EdgeInsets.all(padding),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _TopBar(),
              const SizedBox(height: 30),
              _StatsCards(isNarrow: isNarrow),
              const SizedBox(height: 30),
              isNarrow
                  ? Column(
                children: const [
                  _ChartBlock(),
                  SizedBox(height: 20),
                  _TableBlock(),
                ],
              )
                  : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Expanded(child: _ChartBlock()),
                  SizedBox(width: 20),
                  Expanded(child: _TableBlock()),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}

// --------------------------------------
//              TOP BAR
// --------------------------------------

class _TopBar extends StatelessWidget {
  const _TopBar();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Dashboard",
          style: TextStyle(
            color: Colors.white,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        GestureDetector(
          onTap: () {
            print("User avatar clicked!");
          },
          child: CircleAvatar(
            radius: 22,
            backgroundColor: Colors.white24,
            child: const Icon(Icons.person, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

// --------------------------------------
//           STATISTIC CARDS
// --------------------------------------

class _StatsCards extends StatelessWidget {
  final bool isNarrow;
  const _StatsCards({this.isNarrow = false});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double titleSize = screenWidth < 600 ? 14 : 16;
    double valueSize = screenWidth < 600 ? 20 : 28;

    Widget buildCard(IconData icon, String title, String value, VoidCallback onTap) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF2A2A2A),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: Colors.white, size: 28),
              const SizedBox(height: 12),
              Text(title, style: TextStyle(fontSize: titleSize, color: Colors.white70)),
              const SizedBox(height: 8),
              Text(value,
                  style: TextStyle(
                      fontSize: valueSize, fontWeight: FontWeight.bold, color: Colors.white)),
            ],
          ),
        ),
      );
    }

    return isNarrow
        ? Column(
      children: [
        buildCard(Icons.people, "Users", "12,340", () => print("Users clicked")),
        const SizedBox(height: 20),
        buildCard(Icons.shopping_cart, "Orders", "2,841", () => print("Orders clicked")),
        const SizedBox(height: 20),
        buildCard(Icons.attach_money, "Revenue", "\$48,300", () => print("Revenue clicked")),
      ],
    )
        : Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: buildCard(Icons.people, "Users", "12,340", () => print("Users clicked"))),
        const SizedBox(width: 20),
        Expanded(child: buildCard(Icons.shopping_cart, "Orders", "2,841", () => print("Orders clicked"))),
        const SizedBox(width: 20),
        Expanded(child: buildCard(Icons.attach_money, "Revenue", "\$48,300", () => print("Revenue clicked"))),
      ],
    );
  }
}

// --------------------------------------
//              CHART BLOCK
// --------------------------------------

class _ChartBlock extends StatelessWidget {
  const _ChartBlock();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Analytics",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          const Spacer(),
          Center(
            child: Text(
              "Chart Placeholder",
              style: TextStyle(color: Colors.white.withOpacity(0.4)),
            ),
          ),
          const Spacer(),
        ],
      ),
    );
  }
}

// --------------------------------------
//              TABLE BLOCK
// --------------------------------------

class _TableBlock extends StatelessWidget {
  const _TableBlock();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Latest Users",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView(
              physics: const BouncingScrollPhysics(),
              children: [
                _tableRow("Alex Ivanov", "alex@mail.com"),
                _tableRow("John Smith", "john@mail.com"),
                _tableRow("Luna Stark", "luna@mail.com"),
                _tableRow("Mira Tesla", "mira@mail.com"),
                _tableRow("Leo Messi", "leo@mail.com"),
                _tableRow("Ada Lovelace", "ada@mail.com"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tableRow(String name, String email) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(name, style: const TextStyle(color: Colors.white70)),
          Text(email, style: const TextStyle(color: Colors.white38)),
        ],
      ),
    );
  }
}
