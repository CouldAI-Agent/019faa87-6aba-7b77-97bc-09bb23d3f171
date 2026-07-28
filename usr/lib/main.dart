import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mimari Cephe Tasarımı',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        scaffoldBackgroundColor: const Color(0xFFF0F2F5),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const FacadeDesignScreen(),
      },
    );
  }
}

class FacadeDesignScreen extends StatelessWidget {
  const FacadeDesignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mimari Cephe Tasarımı'),
        backgroundColor: Colors.blueGrey.shade800,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 600;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: isMobile
                ? Column(
                    children: _buildBuildings(),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: _buildBuildings(),
                  ),
          );
        },
      ),
    );
  }

  List<Widget> _buildBuildings() {
    return [
      const LeftBuilding(),
      const SizedBox(height: 48, width: 48),
      const RightBuilding(),
    ];
  }
}

class LeftBuilding extends StatelessWidget {
  const LeftBuilding({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            offset: const Offset(10, 10),
            blurRadius: 15,
          ),
          BoxShadow(
            color: Colors.white.withOpacity(0.8),
            offset: const Offset(-5, -5),
            blurRadius: 10,
          ),
        ],
        border: Border.all(color: Colors.grey.shade400, width: 2),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Roof part
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.blueGrey.shade700,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
              border: Border.all(color: Colors.blueGrey.shade900),
            ),
            alignment: Alignment.center,
            child: const Text(
              'Sol Bina - Ticari',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),
          // 5 Shops on ground floor
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: List.generate(5, (index) => _buildShop(index + 1)),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget _buildShop(int number) {
    return Container(
      width: 80,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.grey.shade500),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(inset: true, dx: 0, dy: 4),
            blurRadius: 4,
          )
        ],
      ),
      child: Column(
        children: [
          Container(
            height: 25,
            width: double.infinity,
            color: Colors.redAccent.shade700,
            alignment: Alignment.center,
            child: Text(
              'Dükkan $number',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.lightBlue.shade50,
                border: Border.all(color: Colors.blueGrey.shade200),
              ),
              child: const Center(
                child: Icon(Icons.storefront, color: Colors.blueGrey),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RightBuilding extends StatelessWidget {
  const RightBuilding({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        color: Colors.grey.shade200,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            offset: const Offset(15, 15),
            blurRadius: 20,
          ),
          BoxShadow(
            color: Colors.white.withOpacity(0.9),
            offset: const Offset(-5, -5),
            blurRadius: 10,
          ),
        ],
        border: Border.all(color: Colors.grey.shade400, width: 2),
      ),
      // 3D Perspective Transform
      transform: Matrix4.identity()
        ..setEntry(3, 2, 0.001)
        ..rotateY(-0.05),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Roof part
          Container(
            height: 30,
            decoration: BoxDecoration(
              color: Colors.blueGrey.shade800,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
              border: Border.all(color: Colors.blueGrey.shade900),
            ),
            alignment: Alignment.center,
            child: const Text(
              'Sağ Bina - Konut',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
          const SizedBox(height: 10),
          // 5 Floors stacked
          ...List.generate(5, (index) => _buildFloor(5 - index)),
          // Ground entrance
          _buildGroundEntrance(),
        ],
      ),
    );
  }

  Widget _buildFloor(int level) {
    return Container(
      height: 70,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.grey.shade400),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(2, 4),
            blurRadius: 4,
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildWindow(),
          _buildWindow(),
        ],
      ),
    );
  }

  Widget _buildWindow() {
    return Container(
      width: 50,
      height: 45,
      decoration: BoxDecoration(
        color: Colors.lightBlue.shade100,
        border: Border.all(color: Colors.blueGrey.shade300, width: 2),
        borderRadius: BorderRadius.circular(2),
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              width: double.infinity,
              height: 2,
              color: Colors.blueGrey.shade300,
            ),
          ),
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 2,
              height: double.infinity,
              color: Colors.blueGrey.shade300,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGroundEntrance() {
    return Container(
      height: 70,
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.brown.shade100,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(4)),
        border: Border.all(color: Colors.grey.shade400),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.brown.shade800,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              border: Border.all(color: Colors.brown.shade900),
            ),
            child: const Icon(Icons.door_front_door, color: Colors.white, size: 40),
          )
        ],
      ),
    );
  }
}
