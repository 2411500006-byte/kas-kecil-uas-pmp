import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'package:flutter/services.dart';
import '../providers/transaction_provider.dart';
import '../models/transaction_model.dart';
import 'login_screen.dart';
import 'api_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const platform = MethodChannel("kas_kecil/battery");
  String _baterai = '...';

  Future<void> _cekBaterai() async {
    try {
      final int result = await platform.invokeMethod('getBatteryLevel');
      if (mounted) setState(() => _baterai = '$result%');
    } on PlatformException {
      if (mounted) setState(() => _baterai = 'Gagal');
    }
  }

  @override
  void initState() {
    super.initState();
    _cekBaterai();
    Future.microtask(() {
      if (!mounted) return;
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        Provider.of<TransactionProvider>(context, listen: false)
            .listen(user.uid);
      }
    });
  }

  void _showDialog({TransactionModel? data}) {
    final titleCtrl = TextEditingController(text: data?.title ?? '');
    final amountCtrl = TextEditingController(
        text: data != null ? data.amount.toStringAsFixed(0) : '');
    String type = data?.type ?? 'Masuk';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setStateDialog) => AlertDialog(
          title: Text(data == null ? 'Tambah Transaksi' : 'Edit Transaksi'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleCtrl,
                decoration: InputDecoration(
                  labelText: 'Judul',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),
              TextField(
                controller: amountCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Nominal',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  ChoiceChip(
                    label: Text('Masuk'),
                    selected: type == 'Masuk',
                    onSelected: (_) =>
                        setStateDialog(() => type = 'Masuk'),
                  ),
                  SizedBox(width: 8),
                  ChoiceChip(
                    label: Text('Keluar'),
                    selected: type == 'Keluar',
                    onSelected: (_) =>
                        setStateDialog(() => type = 'Keluar'),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () async {
                final user = FirebaseAuth.instance.currentUser;
                if (user == null) return;
                // INI YANG DIBENERIN: double, bukan int!
                final amount =
                    double.tryParse(amountCtrl.text) ?? 0;
                if (titleCtrl.text.isEmpty || amount <= 0) return;

                final provider = Provider.of<TransactionProvider>(
                    context,
                    listen: false);

                if (data == null) {
                  await provider.add(TransactionModel(
                    id: '',
                    title: titleCtrl.text,
                    amount: amount,
                    type: type,
                    uid: user.uid,
                    createdAt: DateTime.now(),
                  ));
             } else {
  // Update butuh 2 parameter: id + Map
  // Jadi kita bikin Model dulu, terus ubah jadi Map pake .toMap()
  final updated = TransactionModel(
    id: data.id,
    title: titleCtrl.text,
    amount: amount,
    type: type,
    uid: user.uid,
    createdAt: data.createdAt,
  );
  await provider.update(data.id, updated.toMap());
}
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: Text('Simpan'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final provider = Provider.of<TransactionProvider>(context);
    final items = provider.items;

    // INI JUGA DIBENERIN: double!
    double totalMasuk = 0;
    double totalKeluar = 0;
    for (var e in items) {
      if (e.type == 'Masuk') {
        totalMasuk += e.amount;
      } else {
        totalKeluar += e.amount;
      }
    }
    final saldo = totalMasuk - totalKeluar;

    return Scaffold(
      appBar: AppBar(
        title: Text('Kas Kecil'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.list_alt),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ApiListScreen()),
              );
            },
          ),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                );
              }
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(user?.email ?? '-',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
                Row(
                  children: [
                    Icon(Icons.battery_full,
                        color: Colors.green, size: 20),
                    SizedBox(width: 4),
                    Text('Baterai: $_baterai',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16),
            child: AnimatedContainer(
              duration: Duration(milliseconds: 600),
              curve: Curves.easeInOut,
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: saldo >= 0 ? Colors.blue : Colors.red,
                borderRadius:
                    BorderRadius.circular(saldo >= 0 ? 12 : 24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Total Saldo',
                      style: TextStyle(color: Colors.white70)),
                  SizedBox(height: 8),
                  AnimatedSwitcher(
                    duration: Duration(milliseconds: 500),
                    transitionBuilder: (child, animation) {
                      return ScaleTransition(
                          scale: animation, child: child);
                    },
                    child: Text(
                      'Rp ${saldo.toStringAsFixed(0)}',
                      key: ValueKey(saldo),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Masuk: Rp ${totalMasuk.toStringAsFixed(0)}  |  Keluar: Rp ${totalKeluar.toStringAsFixed(0)}',
                    style: TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: items.isEmpty
                ? Center(child: Text('Belum ada transaksi'))
                : ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (ctx, i) {
                      final trx = items[i];
                      final isMasuk = trx.type == 'Masuk';
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: isMasuk
                              ? Colors.green.shade100
                              : Colors.red.shade100,
                          child: Icon(
                              isMasuk
                                  ? Icons.arrow_upward
                                  : Icons.arrow_downward,
                              color: isMasuk
                                  ? Colors.green
                                  : Colors.red),
                        ),
                        title: Text(trx.title),
                        subtitle: Text(trx.type),
                        trailing: Text(
                          '${isMasuk ? '+' : '-'} Rp ${trx.amount.toStringAsFixed(0)}',
                          style: TextStyle(
                            color:
                                isMasuk ? Colors.green : Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        onTap: () => _showDialog(data: trx),
                        onLongPress: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (c) => AlertDialog(
                              title: Text('Hapus?'),
                              content:
                                  Text('Hapus "${trx.title}"?'),
                              actions: [
                                TextButton(
                                  onPressed: () =>
                                      Navigator.pop(c, false),
                                  child: Text('Batal'),
                                ),
                                ElevatedButton(
                                  onPressed: () =>
                                      Navigator.pop(c, true),
                                  child: Text('Hapus'),
                                ),
                              ],
                            ),
                          );
                          if (confirm == true) {
                            await provider.delete(trx.id);
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showDialog(),
        child: Icon(Icons.add),
      ),
    );
  }
}