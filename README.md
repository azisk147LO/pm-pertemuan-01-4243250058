# Tugas Rutin 1 - Setup Environment dan Hello World Flutter

Mata kuliah: Pemrograman Mobile (3KOM40215)

## Identitas

- Nama : Azis Kurniadi
- NIM : 4243250058
- Kelas : PSIK24C

## Versi Flutter

```
Flutter 3.50.2 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 7ba05ddf9b (34 hours ago) • 2026-12-04 15:16:04 -0800
Engine • hash 30b324ad2b91dcbebcffcb12b29235730e06170e (revision 243fd89367) (3 days ago) • 2026-12-02 22:13:26.000Z
Tools • Dart 3.14.2 • DevTools 2.61.0
```

## flutter doctor

![flutter doctor](screenshots/flutter-doctor.png)

Flutter, Android toolchain, dan Connected device sudah bertanda centang. Tanda silang pada Visual Studio saya biarkan karena itu hanya untuk aplikasi desktop Windows.

## Aplikasi berjalan

![aplikasi hello world](screenshots/hello-world.png)

Aplikasi dijalankan di emulator Pixel 8. Tampilannya berisi logo Flutter, tulisan "Hello, World!", nama, NIM, dan kelas. Widget tambahan yang saya pakai adalah ElevatedButton "Sapa" yang menampilkan SnackBar ketika ditekan.

## Kendala dan solusi

1. Build pertama gagal dengan pesan bahwa NDK 28.2.13676358 tidak terpasang di folder SDK. Di komputer saya baru ada NDK versi 30. Solusinya, saya pasang NDK 28.2.13676358 secara manual lewat SDK Manager (tab SDK Tools, centang Show Package Details), lalu menjalankan flutter run lagi.
2. Emulator gagal menyala dengan pesan "failed to connect within 5 minutes". Solusinya, saya mengaktifkan Windows Hypervisor Platform dan Virtual Machine Platform lewat Turn Windows features on or off, lalu menyalakan emulator dengan Cold Boot.
3. Ponsel Samsung saya tidak terdeteksi lewat kabel USB-C ke USB-C, karena pilihan USB controlled by tidak bisa diganti ke Connected device. Solusinya, saya pindah memakai emulator.
4. Setelah isi main.dart saya ganti, layar emulator menjadi merah dan menampilkan galat. Ternyata hot reload tidak bisa menyesuaikan kelas lama yang sudah dihapus. Solusinya, saya melakukan hot restart dengan menekan R di terminal.

## Penggunaan AI

Saya memakai AI (Claude) untuk membantu menyusun serta memandu langkah instalasi. Semua perintah saya jalankan sendiri dan hasilnya saya cek langsung di emulator. Dari proses ini saya jadi paham alur menyiapkan Flutter (Git, Flutter SDK, Android SDK, emulator), cara membaca hasil flutter doctor, dan struktur dasar aplikasi Flutter (MaterialApp, Scaffold, widget tree).