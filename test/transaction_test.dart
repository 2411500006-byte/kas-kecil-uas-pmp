import 'package:flutter_test/flutter_test.dart';
import 'package:kas_kecil/models/transaction_model.dart';

TransactionModel buatTransaksi({
  required String type,
  required double amount,
}) {
  return TransactionModel(
    id: '1',
    title: 'Test $type',
    amount: amount,
    type: type,
    uid: 'user123',
    createdAt: DateTime(2026, 12, 7),
  );
}

double hitungSaldo(List<TransactionModel> list) {
  double masuk = list
      .where((e) => e.type == 'pemasukan')
      .fold(0, (a, b) => a + b.amount);
  double keluar = list
      .where((e) => e.type == 'pengeluaran')
      .fold(0, (a, b) => a + b.amount);
  return masuk - keluar;
}

void main() {
  test('1. toMap menyimpan data dengan benar', () {
    final t = buatTransaksi(type: 'pemasukan', amount: 100000);
    final map = t.toMap();
    expect(map['title'], 'Test pemasukan');
    expect(map['amount'], 100000);
    expect(map['type'], 'pemasukan');
    expect(map['uid'], 'user123');
  });

  test('2. Saldo = pemasukan - pengeluaran pakai model asli', () {
    final list = [
      buatTransaksi(type: 'pemasukan', amount: 100000),
      buatTransaksi(type: 'pemasukan', amount: 50000),
      buatTransaksi(type: 'pengeluaran', amount: 20000),
    ];
    expect(hitungSaldo(list), 130000);
  });

  test('3. Saldo 0 kalau tidak ada transaksi', () {
    expect(hitungSaldo([]), 0);
  });
}