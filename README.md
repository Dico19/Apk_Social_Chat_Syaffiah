# Mini Sosial Chat

## Nama Aplikasi
Mini Sosial Chat – APK Social Chat Syaffiah

## Deskripsi Singkat
Mini Sosial Chat adalah aplikasi forum & chat sederhana berbasis Flutter.  
Pengguna dapat melihat postingan di beranda, membuka list chat, membuat postingan baru, melihat notifikasi aktivitas, dan melihat profil diri dalam satu aplikasi dengan navigasi yang rapi.

---

# 🪪 Identitas

- *Nama*  : SYAFFIYAH YUSTIFANI 
- *NIM*   : 14022300044
- *Kelas* : 5B-INF
- *Mata Kuliah* : Pemrograman Mobile
- *Dosen Pengampu* : Faisal Akhmad S.Kom., M.Kom.
- *Prodi* : Sistem Informasi
- *Fakultas* : Ilmu Komputer
- *UNIVERSITAS BINA BANGSA SERANG*

---

## Fitur

1. **Bottom Navigation dengan 5 Halaman**
   - Beranda
   - Chat
   - Posting
   - Notif
   - Profil

2. **Halaman Beranda (Feed)**
   - Menampilkan daftar postingan dummy.
   - Setiap kartu berisi avatar user, nama, waktu posting, dan isi postingan.
   - Tombol aksi: like, comment, share (masih dummy).

3. **Halaman Chat**
   - List percakapan dengan beberapa “Teman”.
   - Setiap item menampilkan avatar, nama teman, pesan terakhir, dan jam.
   - Tap pada salah satu teman akan membuka halaman detail chat.

4. **Halaman Detail Chat**
   - Menampilkan percakapan sederhana (dummy chat).
   - Bubble chat kanan–kiri untuk membedakan pengirim.
   - Input text dan tombol kirim (menampilkan SnackBar sebagai dummy kirim pesan).

5. **Halaman Posting**
   - TextField untuk menulis postingan baru.
   - Tombol “Posting” yang menampilkan SnackBar (dummy kirim postingan).

6. **Halaman Notifikasi**
   - Menampilkan daftar notifikasi dummy:
     - Like, komentar, pesan baru, dan topik baru di forum.
   - Setiap notifikasi menampilkan avatar user lain dan waktu “Baru saja”.

7. **Halaman Profil**
   - Menampilkan foto profil pemilik aplikasi (diambil dari `assets/profile.jpeg`).
   - Menampilkan nama, username, dan statistik (jumlah posting, pengikut, mengikuti).
   - Menampilkan bio singkat.
   - Tombol “Edit Profil (dummy)” untuk aksi ke depan.

8. **Navigation Drawer**
   - Dapat dibuka dari ikon menu di kiri atas AppBar.
   - Menampilkan:
     - Informasi akun (nama, email, foto profil).
     - Switch **Mode Gelap** (dark mode on/off).
     - Menu Settings, Help, dan Logout (masih dummy dengan SnackBar).

9. **Mode Gelap (Dark Mode)**
   - Toggle dark/light mode melalui Drawer.
   - Tema menggunakan `Material 3` dengan `colorSchemeSeed` warna teal.

10. **Asset Avatar Pengguna**
    - Foto profil utama menggunakan `assets/profile.jpeg`.
    - Avatar pengguna lain (di feed, chat, notif) menggunakan:
      - `assets/user1.jpeg`
      - `assets/user2.jpg`
      - `assets/user3.jpg`
      - `assets/user4.jpg`
      - `assets/user5.jpg`
      - `assets/user6.jpg`
      - `assets/user7.jpg`

---

## Cara Menjalankan

1. **Persiapan**
   - Pastikan sudah menginstall:
     - [Flutter SDK](https://flutter.dev)
     - Android Studio / VS Code + Flutter & Dart plugin
   - Pastikan emulator Android atau device fisik sudah siap.

2. **Clone Repository**
   ```bash
   git clone https://github.com/USERNAME/apk_social_chat_syaffiah.git
   cd apk_social_chat_syaffiah

3. **Install Dependency**
  flutter pub get

4. **Jalankan Aplikasi**
   flutter run

5. **Konfigurasi Asset (sudah diset di pubspec.yaml)**
   - Pastikan di pubspec.yaml terdapat konfigurasi:
   flutter:
  uses-material-design: true
  assets:
    - assets/profile.jpeg
    - assets/user1.jpeg
    - assets/user2.jpg
    - assets/user3.jpg
    - assets/user4.jpg
    - assets/user5.jpg
    - assets/user6.jpg
    - assets/user7.jpg
    
---

 # 📷 Screenshot Halaman Utama
![Home](screenshots/home.png)
![Chat](screenshots/chat.png)
![Chatting](screenshots/chatting.png)
![Navbar](screenshots/navbar.png)
![Profile](screenshots/profile.png)
![Notif](screenshots/notif.png)
![Posting](screenshots/posting.png)

---

# Catatan Commit
- feat: add bottom navigation and dark mode) dan bukan hanya first commit.
