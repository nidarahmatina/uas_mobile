# Wisata Indonesia

Aplikasi Wisata Indonesia adalah aplikasi mobile berbasis Flutter yang dirancang untuk memberikan informasi mengenai berbagai destinasi wisata yang ada di seluruh Indonesia. Aplikasi ini membantu pengguna dalam menjelajahi tempat-tempat wisata menarik melalui tampilan yang interaktif, informatif, dan mudah digunakan.

## Tema dan Tujuan Aplikasi

Tema utama dari aplikasi ini adalah pariwisata digital Indonesia. Tujuannya adalah untuk:
- Menyediakan informasi lengkap mengenai destinasi wisata di Indonesia, termasuk nama tempat, lokasi, kategori, deskripsi, dan harga tiket.
- Membantu pengguna merencanakan perjalanan wisata dengan lebih mudah dan praktis.
- Meningkatkan daya tarik dan promosi pariwisata dalam negeri melalui media digital yang menarik.
- Menjadi sarana pembelajaran pengembangan aplikasi mobile berbasis Flutter dengan penerapan layout responsif dan navigasi yang efisien.

## Daftar Halaman dan Fungsinya

| Halaman | Fungsi |
|----------|--------|
| Halaman Masuk (Onboarding Page) | Halaman pembuka yang memperkenalkan aplikasi dan mengarahkan pengguna ke halaman utama. |
| Home Page | Halaman utama yang menampilkan menu navigasi ke berbagai fitur seperti destinasi, transportasi, tiket, dan rencana. |
| Daftar Wisata Page | Menampilkan daftar tempat wisata berdasarkan kategori tertentu dengan gambar, nama, dan lokasi. |
| Detail Wisata Page | Menampilkan informasi lengkap mengenai destinasi wisata yang dipilih, termasuk deskripsi, harga tiket, dan durasi kunjungan. |
| Ticket Page | Halaman formulir untuk pemesanan tiket wisata dengan input nama dan destinasi. |
| Rencana Page | Tempat bagi pengguna untuk membuat atau mengelola rencana perjalanan wisata. |
| Transportasi Page | Memberikan informasi mengenai berbagai pilihan transportasi wisata seperti mobil sewa, bus, motor, dan kereta wisata. |

## Struktur Folder Utama

```
assets/
│
├── data/
│   └── place.json     

lib/
│
├── models/
│   └── place_model.dart               
│
├── pages/
│   ├── onboarding_page.dart            
│   ├── home_page.dart                
│   ├── daftar_wisata_page.dart       
│   ├── detail_wisata_page.dart        
│   ├── ticket_page.dart               
│   ├── transportasi_page.dart          
│   └── rencana_page.dart               
│
├── services/
│   └── place_service.dart              
├── widgets/
│   └── place_card.dart                 
│
├── utils/
│   └── app_routes.dart                
│
└── main.dart                           

## Cara Menjalankan Aplikasi

1. Pastikan Flutter sudah terpasang di komputer Anda.  

2. Ketik lutter run untuk menjalankan program lewat terminal

3. Masuk ke halaman onboarding_page

4. Masuk ke halaman home. terdapat empat ikon (destinasi, ticket, rencana, dan transportasi) pilih salah satu yang diinginkan.

## Teknologi dan Komponen yang Digunakan

- Flutter SDK  
- Dart Language  
- Material Design Widgets  
- Smooth Page Indicator  

## Pengembang

Nama: Nida Rahmatina  
Proyek: Aplikasi Wisata Indonesia (Flutter)  
Tahun: 2025  
