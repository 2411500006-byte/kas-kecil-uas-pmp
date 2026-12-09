# Kas Kecil - UAS Mobile Programming

Aplikasi pencatatan keuangan harian dengan Firebase Auth, Firestore, REST API, Animasi, dan Platform Channel.

## Anggota Kelompok

| Nama | NIM | Peran |
| --- | --- | --- |
| Ahmad Aziz | ISI NIM ADEK DISINI | Fullstack - Auth, Firestore, API, Animasi, Testing |

## Fitur Utama

- Login / Register Firebase Auth
- CRUD Transaksi Firestore (Tambah, Edit, Hapus)
- Saldo Realtime dengan AnimatedContainer (Biru saat positif, Merah saat minus)
- List Produk dari REST API (Dio) + Detail
- Animasi Hero List ke Detail
- Platform Channel - Cek Baterai
- Provider: AuthProvider, TransactionProvider, ApiProvider

## Cara Menjalankan

```bash
flutter pub get
flutterfire configure
flutter run