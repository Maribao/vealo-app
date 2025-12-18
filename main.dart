import 'package:flutter/material.dart';

void main() {
  runApp(const VealoOnlineApp());
}

class VealoOnlineApp extends StatelessWidget {
  const VealoOnlineApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'vealo.online',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: Colors.cyanAccent,
        scaffoldBackgroundColor: const Color(0xFF050505),
      ),
      home: const ScannerScreen(),
    );
  }
}

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool _isScanning = false;

  void _simularEscaneo() async {
    setState(() => _isScanning = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isScanning = false);

    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF121212),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => const ResultsPanel(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fondo oscuro elegante
          Container(color: Colors.black),
          
          // El visor del escáner
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _isScanning ? Colors.cyanAccent : Colors.white24, 
                      width: 3
                    ),
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: _isScanning ? [
                      BoxShadow(color: Colors.cyanAccent.withOpacity(0.5), blurRadius: 20)
                    ] : [],
                  ),
                  child: _isScanning 
                    ? const Center(child: CircularProgressIndicator(color: Colors.cyanAccent))
                    : const Icon(Icons.qr_code_scanner, size: 80, color: Colors.white10),
                ),
                const SizedBox(height: 30),
                Text(
                  _isScanning ? "CONECTANDO CON TIENDAS..." : "VEALO.ONLINE",
                  style: TextStyle(
                    color: _isScanning ? Colors.cyanAccent : Colors.white54,
                    letterSpacing: 4,
                    fontWeight: FontWeight.bold,
                    fontSize: 14
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: FloatingActionButton.extended(
          onPressed: _isScanning ? null : _simularEscaneo,
          backgroundColor: Colors.cyanAccent,
          elevation: 10,
          label: const Text("ESCANEAR PRODUCTO", 
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          icon: const Icon(Icons.camera_alt, color: Colors.black),
        ),
      ),
    );
  }
}

class ResultsPanel extends StatelessWidget {
  const ResultsPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.5,
      maxChildSize: 0.9,
      expand: false,
      builder: (_, controller) => Container(
        padding: const EdgeInsets.all(25),
        child: ListView(
          controller: controller,
          children: [
            Center(child: Container(width: 50, height: 5, decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)))),
            const SizedBox(height: 25),
            const Text("OBJETO IDENTIFICADO", style: TextStyle(color: Colors.cyanAccent, fontSize: 12, fontWeight: FontWeight.bold)),
            const Text("Producto Electrónico / Gadget", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Divider(height: 40, color: Colors.white10),
            _buildMarketTile("Amazon", "Bajo precio: \$29.99", Icons.shopping_cart),
            _buildMarketTile("AliExpress", "Oferta: \$18.50", Icons.Flash_on),
            _buildMarketTile("eBay", "Subasta activa", Icons.gavel),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white10,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))
              ),
              onPressed: () => Navigator.pop(context),
              child: const Text("VOLVER A ESCANEAR", style: TextStyle(color: Colors.white)),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildMarketTile(String name, String price, IconData icon) {
    return Card(
      color: Colors.white.withOpacity(0.05),
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: Icon(icon, color: Colors.cyanAccent),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(price),
        trailing: const Icon(Icons.open_in_new, size: 18),
      ),
    );
  }
}