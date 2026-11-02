import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kas Kecil',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    final emailCtrl = TextEditingController(text: 'test@uts.com');
    final passCtrl = TextEditingController(text: '123456');
    return Scaffold(
      appBar: AppBar(title: const Text('Login Kas Kecil')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.account_balance_wallet, size: 80, color: Colors.blue),
          const SizedBox(height: 24),
          TextField(controller: emailCtrl, decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder(), prefixIcon: Icon(Icons.email))),
          const SizedBox(height: 16),
          TextField(controller: passCtrl, obscureText: true, decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder(), prefixIcon: Icon(Icons.lock))),
          const SizedBox(height: 24),
          SizedBox(width: double.infinity, height: 50, child: ElevatedButton(onPressed: () { Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => HomeKasPage(email: emailCtrl.text))); }, child: const Text('LOGIN'))),
        ]),
      ),
    );
  }
}

class Transaksi {
  String judul; int jumlah; bool isMasuk; DateTime tanggal;
  Transaksi({required this.judul, required this.jumlah, required this.isMasuk, required this.tanggal});
}

class HomeKasPage extends StatefulWidget {
  final String email;
  const HomeKasPage({super.key, required this.email});
  @override
  State<HomeKasPage> createState() => _HomeKasPageState();
}

class _HomeKasPageState extends State<HomeKasPage> {
  List<Transaksi> list = [
    Transaksi(judul: 'Modal Awal UTS', jumlah: 500000, isMasuk: true, tanggal: DateTime.now()),
    Transaksi(judul: 'Beli ATK', jumlah: 50000, isMasuk: false, tanggal: DateTime.now()),
  ];

  int get saldo => list.fold(0, (s, t) => s + (t.isMasuk ? t.jumlah : -t.jumlah));

  void tambahTransaksi(bool isMasuk) {
    final judulCtrl = TextEditingController();
    final jumlahCtrl = TextEditingController();
    showDialog(context: context, builder: (ctx) => AlertDialog(
      title: Text(isMasuk ? 'Uang Masuk' : 'Uang Keluar'),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(controller: judulCtrl, decoration: const InputDecoration(labelText: 'Keterangan')),
        const SizedBox(height: 12),
        TextField(controller: jumlahCtrl, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Jumlah (Rp)')),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Batal')),
        ElevatedButton(onPressed: () {
          if (judulCtrl.text.isNotEmpty && jumlahCtrl.text.isNotEmpty) {
            setState(() { list.add(Transaksi(judul: judulCtrl.text, jumlah: int.parse(jumlahCtrl.text), isMasuk: isMasuk, tanggal: DateTime.now())); });
            Navigator.pop(ctx);
          }
        }, child: const Text('Simpan')),
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Halo, ${widget.email}'), actions: [IconButton(onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage())), icon: const Icon(Icons.logout))]),
      body: Column(children: [
        Container(width: double.infinity, margin: const EdgeInsets.all(16), padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: Colors.blue, borderRadius: BorderRadius.circular(16)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('Saldo Kas Kecil', style: TextStyle(color: Colors.white70)), const SizedBox(height: 8), Text('Rp $saldo', style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)), const SizedBox(height: 4), Text('${list.length} Transaksi', style: const TextStyle(color: Colors.white70))])),
        Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Row(children: [Expanded(child: ElevatedButton.icon(onPressed: () => tambahTransaksi(true), icon: const Icon(Icons.add), label: const Text('Masuk'), style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white))), const SizedBox(width: 12), Expanded(child: ElevatedButton.icon(onPressed: () => tambahTransaksi(false), icon: const Icon(Icons.remove), label: const Text('Keluar'), style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white)))])),
        const SizedBox(height: 16),
        const Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: Align(alignment: Alignment.centerLeft, child: Text('Riwayat Transaksi', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)))),
        Expanded(child: ListView.builder(itemCount: list.length, itemBuilder: (_, i) { final t = list[list.length - 1 - i]; return ListTile(leading: CircleAvatar(backgroundColor: t.isMasuk ? Colors.green.shade100 : Colors.red.shade100, child: Icon(t.isMasuk ? Icons.arrow_downward : Icons.arrow_upward, color: t.isMasuk ? Colors.green : Colors.red)), title: Text(t.judul), subtitle: Text('${t.tanggal.day}/${t.tanggal.month}/${t.tanggal.year}'), trailing: Text('${t.isMasuk ? '+' : '-'} Rp ${t.jumlah}', style: TextStyle(color: t.isMasuk ? Colors.green : Colors.red, fontWeight: FontWeight.bold))); })),
      ]),
    );
  }
}