import 'package:flutter/material.dart';

void main() => runApp(const WhatsAppModStrApp());

class WhatsAppModStrApp extends StatelessWidget {
  const WhatsAppModStrApp({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF071426);
    const blue = Color(0xFF1677FF);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'WHATSAPP MOD STR',
      theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: blue, brightness: Brightness.dark), scaffoldBackgroundColor: navy),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;
  final titles = const ['Pesan', 'Kontak', 'Grup', 'Pengaturan'];
  @override
  Widget build(BuildContext context) {
    final icons = [Icons.chat_bubble_rounded, Icons.people_alt_rounded, Icons.groups_rounded, Icons.settings_rounded];
    return Scaffold(
      appBar: AppBar(title: const Text('WHATSAPP MOD STR', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: .5)), actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.search_rounded))]),
      body: SafeArea(child: Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF126BDB), Color(0xFF123B75)]), borderRadius: BorderRadius.circular(24)), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('SELAMAT DATANG', style: TextStyle(color: Colors.white70, letterSpacing: 2, fontSize: 11)), SizedBox(height: 8), Text('Tetap terhubung.', style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold, color: Colors.white)), SizedBox(height: 6), Text('WHATSAPP MOD STR • Preview aplikasi', style: TextStyle(color: Colors.white70))])),
        const SizedBox(height: 24), Text(titles[tab], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(height: 12),
        if (tab == 0) ...[
          _item(Icons.chat_rounded, 'Belum ada percakapan', 'Percakapan kamu akan muncul di sini.'),
          _item(Icons.lock_outline_rounded, 'Pesan pribadi', 'Fitur chat akan diaktifkan setelah backend disiapkan.'),
        ] else if (tab == 1) _item(Icons.person_add_alt_1_rounded, 'Kontak', 'Daftar kontak akan tersedia setelah akun dibuat.')
        else if (tab == 2) _item(Icons.groups_rounded, 'Grup', 'Buat ruang obrolan bersama teman.')
        else _item(Icons.shield_outlined, 'Akun dan keamanan', 'Pengaturan profil dan privasi.'),
        const Spacer(), const Text('Versi awal • UI preview', style: TextStyle(color: Colors.white54, fontSize: 12)),
      ]))),
      bottomNavigationBar: NavigationBar(selectedIndex: tab, onDestinationSelected: (v) => setState(() => tab = v), destinations: [for (var i = 0; i < titles.length; i++) NavigationDestination(icon: Icon(icons[i]), label: titles[i])]),
    );
  }

  Widget _item(IconData icon, String title, String subtitle) => Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFF10233D), borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white10)), child: Row(children: [Icon(icon, color: const Color(0xFF62A5FF), size: 28), const SizedBox(width: 14), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), const SizedBox(height: 4), Text(subtitle, style: const TextStyle(color: Colors.white60, fontSize: 12))]))]));
}
