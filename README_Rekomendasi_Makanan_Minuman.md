# 🥗 Rekomendasi Menu – Mobile Programming UAS

Aplikasi ini adalah proyek Ujian Akhir Semester UAS untuk mata kuliah Mobile Programming.  
Seluruh data pada aplikasi diambil secara real-time dari REST API, bukan lagi data lokal atau statis.

Aplikasi menampilkan daftar **makanan** dan **minuman**, lengkap dengan kategori, pencarian, detail resep, favorit, hingga fitur planner.

---

## Fitur Utama

### 1. Data Real-Time dari API
Menggunakan dua API publik:
- **TheMealDB** (data makanan)
- **TheCocktailDB** (data minuman)

### 2. Halaman List, Detail, Pencarian
- List makanan / minuman berdasarkan kategori  
- Detail lengkap termasuk gambar, bahan, langkah memasak  
- Search menggunakan API `search.php`

### 3. Favorite (Wishlist)
Pengguna bisa menyimpan menu makanan & minuman ke daftar favorit.  
Menggunakan state management **Provider**.

### 4. Planner Menu Harian
Pengguna bisa menambah makanan/minuman ke jadwal harian.

### 5. Loading / Error State
Setiap pemanggilan API memiliki:
- Loading indicator  
- Error handling  
- Empty data handling  

---

## Arsitektur

Menggunakan **Flutter + Provider** dengan struktur terpisah:

- `models/` → Struct data  
- `services/` → API fetch  
- `providers/` → favorite & planner  
- `widgets/` → komponen UI  
- `pages/` → halaman utama  
- `utils/` → route  

---

## Daftar Endpoint API yang Digunakan

### TheMealDB (API Makanan)

| Fitur | Endpoint |
|------|----------|
| Ambil semua makanan | `search.php?s=` |
| Cari makanan | `search.php?s={query}` |
| Daftar kategori | `list.php?c=list` |
| List makanan per kategori | `filter.php?c={category}` |
| Detail makanan | `lookup.php?i={idMeal}` |

---

### TheCocktailDB (API Minuman)

| Fitur | Endpoint |
|------|----------|
| Daftar kategori | `list.php?c=list` |
| List minuman per kategori | `filter.php?c={category}` |
| Detail minuman | `lookup.php?i={idDrink}` |
| Cari minuman | `search.php?s={query}` |

---

## Cara Instalasi & Menjalankan Aplikasi


1. **Pastikan Flutter sudah terinstal**  
   Cek dengan perintah:  
   `flutter --version`

2. **Clone atau download project**

3. **Install dependency Flutter**

4. **Siapkan perangkat**
- Jalankan emulator Android  
- Atau hubungkan HP Android dan aktifkan USB Debugging  
- Cek perangkat dengan: `flutter devices`

5. **Jalankan aplikasi**

Aplikasi langsung berjalan dan mengambil data secara online dari API.


