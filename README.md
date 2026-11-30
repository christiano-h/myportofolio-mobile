# Ano - Portfolio Mobile

[![CI](https://github.com/christiano-h/myportofolio-mobile-/actions/workflows/main.yaml/badge.svg)](https://github.com/christiano-h/myportofolio-mobile-/actions/workflows/main.yaml)

Aplikasi portofolio pribadi berbasis **Flutter** untuk keperluan tugas Pemrograman Berbasis Platform (PBP).

---

Nama : Christiano Hosea Imannuel

NPM : 2506615280

Kelas : PBP B

---

## Cara Menjalankan

Saya menggunakan Flutter SDK dengan versi Dart yang sesuai `pubspec.yaml`, yaitu `^3.13.7`. Setelah Flutter terpasang, langkah menjalankan proyek ini adalah sebagai berikut.

1. Clone repositori dan masuk ke folder proyek.

   ```bash
   git clone https://github.com/christiano-h/myportofolio-mobile-.git
   cd myportofolio-mobile-
   ```

2. Pasang dependency, hasilkan kode `json_serializable`, dan periksa kode.

   ```bash
   flutter pub get
   dart run build_runner build --delete-conflicting-outputs
   flutter analyze
   ```

3. Siapkan emulator atau perangkat, lalu jalankan aplikasinya. Default `API_BASE_URL` mengarah ke `http://10.0.2.2:8000` (emulator Android). Gunakan `--dart-define=API_BASE_URL=...` untuk menimpa URL backend (misalnya untuk Chrome atau server Django yang sudah di-deploy).

   ```bash
   flutter devices
   # Emulator Android (backend lokal)
   flutter run
   # Chrome / Flutter Web (backend lokal)
   #flutter run -d chrome --dart-define=API_BASE_URL=http://localhost:8000
   # Target backend yang sudah di-deploy (Emulator/Android)
   flutter run --dart-define=API_BASE_URL=https://christiano-hosea-myportofolio.pws.cs.ui.ac.id
   # Target backend yang sudah di-deploy (Chrome / Flutter Web pada port 8080)
   flutter run -d chrome --web-port=8080 --dart-define=API_BASE_URL=https://christiano-hosea-myportofolio.pws.cs.ui.ac.id
   ```

   > **Catatan CORS (Flutter Web):** Origin `http://localhost:8080` telah didaftarkan pada `CORS_ALLOWED_ORIGINS` di environment PWS, sehingga pengujian Flutter Web ke server PWS perlu menggunakan `--web-port=8080` (port `5000` di macOS umumnya dipakai AirPlay Receiver).

   **Backend Django (DRF):**
   - Repositori: [https://github.com/christiano-h/myportofolio](https://github.com/christiano-h/myportofolio)
   - URL API Deploy (PWS): [https://christiano-hosea-myportofolio.pws.cs.ui.ac.id](https://christiano-hosea-myportofolio.pws.cs.ui.ac.id)

## Progres Mingguan

- **Tutorial 08** — Membuat proyek Flutter, memisahkan halaman utama ke `lib/menu.dart`, menggunakan `StatelessWidget`, serta menyusun `InfoCard` dan `ItemCard`.
- **Tugas 7** — Mengisi identitas pribadi dan membuat tombol Lihat Proyek, Tambah Proyek, serta Logout dengan warna biru, hijau, dan merah. Setiap tombol menampilkan SnackBar sesuai nama tombol yang ditekan.
- **Tutorial 09** — Menerapkan navigasi `LeftDrawer` dan membuat formulir tambah proyek (`project_form.dart`) menggunakan `StatefulWidget`, `Form`, dan `GlobalKey<FormState>`.
- **Tugas 8** — Membuat formulir baru Pengalaman (`experience_form.dart`) sesuai model `Experience` Django, menambahkan kartu aksi "Tambah Pengalaman" di beranda via `Navigator.push()`, menambahkan opsi menu drawer bersama via `Navigator.pushReplacement()`, menerapkan validasi input dan `showDatePicker()`, serta menampilkan dialog ringkasan via `AlertDialog`.
- **Tutorial 10** — Mengintegrasikan model `Project` (`@JsonSerializable`), `ApiClient`, `ProjectListScreen`, `ProjectDetailScreen`, autentikasi token (`AuthState`, `LoginScreen`, `ensureLoggedIn`), serta CI/CD GitHub Actions (`very_good_workflows` + `build_apk`).
- **Assignment 9** — Mengintegrasikan bagian `Experience` dengan endpoint DRF `/api/v1/experiences/` (`Experience` model, `getExperiences`, `createExperience`, `ExperienceListScreen`, `ExperienceDetailScreen`, dan refactor `ExperienceFormPage` dengan route guard + penanganan `ApiException` 401).

---

### Tugas 7

1. **Jelaskan apa yang dimaksud dengan widget tree pada Flutter dan bagaimana hubungan induk-anak (parent-child) bekerja antar-widget!**

   Widget tree itu susunan widget yang membentuk tampilan aplikasi, mulai dari widget paling atas sampai komponen kecil seperti teks dan ikon. Di Flutter, saya menyusun halaman dengan memasukkan widget ke dalam widget lain, sehingga bentuknya bercabang seperti pohon.

   Contohnya pada proyek saya, `MyApp` mengembalikan `MaterialApp`, lalu properti `home` berisi `MyHomePage`. Di dalam halaman itu ada `Scaffold` yang menampung AppBar dan isi halaman.

   Hubungan **parent-child** terlihat dari properti `child` dan `children`. `Padding` menerima satu `child`, sedangkan `Column` dan `Row` menerima beberapa widget melalui `children`. Parent memberi batas ukuran (*constraints*) ke child, lalu child menentukan ukuran sesuai batas tersebut, dan parent menempatkannya.

   Pada proyek saya, `Row` menyusun tiga InfoCard secara horizontal, sementara `Column` menyusun bagian profil dan menu secara vertikal. Jadi posisi dan ukuran komponen ikut dipengaruhi susunan parent-nya.

2. **Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya masing-masing!**

   Widget yang saya gunakan langsung pada kode aplikasi di `main.dart` dan `menu.dart` adalah sebagai berikut.

   | Widget | Fungsi pada proyek saya |
   | --- | --- |
   | `MyApp` | Widget buatan saya yang dipanggil melalui `runApp` dan membangun konfigurasi aplikasi. |
   | `MaterialApp` | Mengatur tema Material Design dan halaman awal melalui `home`. |
   | `MyHomePage` | Widget halaman utama yang menyusun profil dan menu portofolio. |
   | `Scaffold` | Menyediakan struktur halaman, termasuk tempat AppBar dan body. |
   | `AppBar` | Menampilkan judul `MyPortfolio` di bagian atas halaman. |
   | `Text` | Menampilkan judul, identitas, sambutan, nama tombol, dan pesan SnackBar. |
   | `Padding` | Memberi jarak di sekitar konten, termasuk body dan teks sambutan. |
   | `Column` | Menyusun beberapa widget secara vertikal. |
   | `Row` | Menyusun tiga InfoCard secara horizontal. |
   | `SizedBox` | Memberi jarak vertikal, misalnya antara profil dan menu. |
   | `Center` | Menempatkan child di tengah ruang yang tersedia. |
   | `GridView.count` | Menyusun tombol menu menjadi kisi tiga kolom melalui `crossAxisCount: 3`. |
   | `InfoCard` | Widget buatan saya untuk menampilkan pasangan judul dan isi identitas. |
   | `Card` | Memberi bentuk kartu pada InfoCard dengan `elevation: 2`. |
   | `Container` | Mengatur lebar dan padding pada isi kartu. |
   | `ItemCard` | Widget buatan saya yang membentuk satu tombol menu dari data `ItemHomepage`. |
   | `Material` | Memberi permukaan berwarna pada tombol dan mendukung efek sentuhan Material. |
   | `InkWell` | Mendeteksi ketukan melalui `onTap` dan memberi efek sentuhan pada kartu. |
   | `Icon` | Menampilkan ikon folder, tambah, dan logout sesuai menu. |
   | `SnackBar` | Menampilkan pesan singkat setelah pengguna menekan tombol. |

   `MyApp`, `MyHomePage`, `InfoCard`, dan `ItemCard` memakai `StatelessWidget` sebagai kelas dasarnya. Saya memisahkan komponen supaya tampilan kartu cukup ditulis sekali dan bisa dipakai berulang dengan data yang berbeda.

   Ada juga widget pendukung yang saya akses melalui `.of(context)`. `Theme` menyediakan tema AppBar, `MediaQuery` menyediakan ukuran layar untuk lebar InfoCard, dan `ScaffoldMessenger` mengelola SnackBar. Ketiganya tersedia dari susunan aplikasi Flutter di atas widget saya.

   `ItemHomepage` menyimpan nama, ikon, dan warna setiap menu. Sementara itu `ThemeData`, `ColorScheme`, `TextStyle`, `EdgeInsets`, `BorderRadius`, dan `IconData` merupakan objek konfigurasi atau data yang dipakai widget.

3. **Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini umumnya digunakan sebagai root widget pada aplikasi Flutter!**

   `MaterialApp` mengatur konfigurasi aplikasi Material Design, seperti tema, halaman awal, navigasi, dan lokalisasi. Widget ini biasanya ditempatkan di bagian atas widget tree supaya konfigurasi tersebut bisa digunakan oleh halaman-halaman di bawahnya.

   Pada proyek saya, `MyApp` mengembalikan `MaterialApp` yang mengatur tema melalui `ThemeData` dan membuka halaman utama lewat `home: MyHomePage()`. Jadi pengaturan aplikasi terkumpul di satu tempat dan lebih mudah di-maintain.

4. **Jelaskan perbedaan antara StatelessWidget dan StatefulWidget! Kapan kita sebaiknya memilih StatelessWidget dan kapan harus menggunakan StatefulWidget?**

   `StatelessWidget` digunakan saat komponen tidak perlu menyimpan state lokal yang berubah. Saya memakainya untuk `InfoCard` dan `ItemCard` karena tampilannya mengikuti data yang diberikan. Widget ini tetap bisa di-build ulang ketika konfigurasi dari parent atau data ancestor berubah.

   `StatefulWidget` digunakan saat komponen perlu menyimpan state yang berubah selama aplikasi berjalan, misalnya status tombol favorit atau indikator sedang menyimpan. Nilainya disimpan pada objek `State`, lalu `setState()` dipakai untuk menjadwalkan build ulang saat perubahan memengaruhi tampilan.

5. **Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di dalam metode build?**

   `BuildContext` itu penunjuk posisi widget di widget tree. Context penting karena dipakai untuk mengakses data atau layanan dari ancestor, seperti tema, ukuran layar, dan navigasi.

   Di metode `build(BuildContext context)`, saya menggunakan `Theme.of(context)` untuk mengambil tema, `MediaQuery.of(context)` untuk membaca ukuran layar, dan `ScaffoldMessenger.of(context)` untuk menampilkan SnackBar. Context yang digunakan harus berada di bawah penyedia layanan tersebut agar bisa ditemukan.

6. **Jelaskan konsep hot reload di Flutter dan apa perbedaannya dengan hot restart! Kapan kita tidak bisa hanya mengandalkan hot reload dan harus melakukan hot restart atau full restart?**

   **Hot reload** menerapkan perubahan kode sambil mempertahankan state aplikasi, tanpa menjalankan ulang `main()` dan `initState()`. Saya bisa memakainya saat mengubah teks, warna, atau tata letak.

   **Hot restart** menjalankan ulang aplikasi Dart dan menghapus state sebelumnya. Ini diperlukan ketika perubahan perlu mengulang inisialisasi di `main()` atau `initState()`, atau saat perubahan struktur tipe tertentu ditolak oleh hot reload.

   **Full restart** menghentikan lalu menjalankan aplikasi kembali, termasuk membangun ulang kode native. Ini diperlukan setelah mengubah kode Kotlin, Java, Swift, atau Objective-C, serta menambah plugin yang membawa kode native.


---

### Tugas 8

1. **Jelaskan perbedaan antara `Navigator.push()`, `Navigator.pushReplacement()`, dan `Navigator.pop()`. Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi Home di drawer membawa pengguna kembali ke halaman utama.**

   * **`Navigator.push()`**: Menambahkan (*push*) sebuah *route* halaman baru ke puncak tumpukan (*stack*) navigasi di atas halaman saat ini. Halaman sebelumnya tetap tersimpan di dalam memori dan riwayat tumpukan, sehingga pengguna dapat kembali ke halaman sebelumnya menggunakan tombol kembali (*back button*) bawaan perangkat atau tombol panah pada AppBar. Metode ini digunakan saat **membuka formulir dari kartu aksi di halaman utama** agar pengguna mudah kembali ke menu utama setelah selesai atau batal mengisi formulir.
   * **`Navigator.pushReplacement()`**: Mengganti (*replace*) halaman yang sedang aktif di puncak *stack* dengan halaman baru tanpa menambah kedalaman tumpukan riwayat. Halaman sebelumnya langsung dihancurkan (*disposed*) dari *stack*. Metode ini sangat ideal digunakan untuk menu navigasi samping (**Drawer**), seperti saat berpindah dari halaman formulir ke halaman formulir lainnya atau ke beranda, guna mencegah penumpukan halaman yang tidak berkesudahan (*infinite stacking loop*).
   * **`Navigator.pop()`**: Menghapus (*pop*) halaman atau modal yang berada di posisi paling atas dari *stack* navigasi dan menampilkan kembali halaman di bawahnya. Metode ini digunakan untuk menutup modal pop-up, seperti menutup `AlertDialog` ringkasan data setelah pengguna menekan tombol "OK".
   * **Opsi Home di Drawer**: Membawa pengguna kembali ke halaman utama dengan memanggil `Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MyHomePage()))`. Dengan mengganti rute aktif secara langsung, aplikasi tidak menumpuk halaman beranda baru di atas halaman formulir, melainkan mereset tampilan kembali ke menu utama secara bersih. Ini juga memungkinkan pengguna di peramban (Chrome) berpindah kembali ke beranda dengan lancar tanpa bergantung pada riwayat *browser back*.

2. **Bagaimana susunan `Scaffold`, `AppBar`, dan `Drawer` membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.**

   * **Susunan `Scaffold`, `AppBar`, dan `Drawer`**: `Scaffold` bertindak sebagai kerangka visual dasar standar Material Design yang menyediakan slot tata letak terstruktur, seperti bagian atas (`appBar`), menu samping (`drawer`), dan area konten utama (`body`). Dengan menggunakan komponen `AppBar` dan `Drawer` yang seragam di seluruh halaman (`MyHomePage`, `ProjectFormPage`, dan `ExperienceFormPage`), pengguna disajikan hierarki visual, posisi tombol menu, dan alur navigasi global yang konsisten di mana pun mereka berada di dalam aplikasi.
   * **Contoh Penggunaan Warna Tema**: Warna tema utama `Colors.indigo` (atau `Theme.of(context).colorScheme.primary`) diaplikasikan secara konsisten di beberapa halaman:
     1. Pada `AppBar` di halaman beranda (`menu.dart`), halaman formulir proyek (`project_form.dart`), dan formulir pengalaman (`experience_form.dart`).
     2. Pada latar belakang `DrawerHeader` di widget bersama `left_drawer.dart`.
     3. Pada tombol aksi simpan (`ElevatedButton`) di kedua formulir portofolio.

3. **Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.**

   * **Alasan Pemilihan Tata Letak Formulir**: Tata letak vertikal berbasis `Column` dipilih karena proses pengisian formulir bersifat sekuensial dari atas ke bawah. Setiap field masukan diberikan ruang yang jelas lengkap dengan label, *hint text*, dan ikon penanda jenis data.
   * **Peran Widget Pengatur Jarak (`Padding` dan `SizedBox`)**: Memberikan ruang bernapas (*whitespace*) yang proporsional antar-elemen input sehingga antarmuka tidak terasa padat, batas ketukan jari (*touch target*) menjadi cukup lebar, serta memisahkan letak tombol simpan dari elemen input terakhir.
   * **Peran Widget Penggulir (`SingleChildScrollView`)**: Sangat krusial saat formulir dibuka pada perangkat berlayar sempit atau saat papan ketik virtual (*soft keyboard*) muncul di layar. Papan ketik memakan lebih dari 40% tinggi layar efektif; tanpa `SingleChildScrollView`, area yang tersisa akan memicu galat visual kuning-hitam garis belang (*RenderFlex overflowed by X pixels*). Dengan widget ini, seluruh input dan tombol Simpan tetap dapat digulir dan dijangkau dengan mudah oleh pengguna.

4. **Apa peran `GlobalKey<FormState>`, `validator`, dan `validate()` saat tombol Simpan ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.**

   * **Peran `GlobalKey<FormState>`**: Berfungsi sebagai referensi pengenal unik global untuk mengakses objek `FormState` dari luar widget pohon `Form`. Kunci ini memungkinkan kita memanggil metode internal state formulir, seperti mengecek validitas dan mereset isian.
   * **Peran `validator`**: Fungsi logika yang disematkan pada setiap `TextFormField`. Fungsi ini menerima masukan nilai saat ini (`String? value`) dan mengembalikan string pesan kesalahan jika data tidak sesuai aturan, atau mengembalikan `null` jika data valid.
   * **Peran `validate()`**: Ketika tombol Simpan ditekan, pemanggilan `_formKey.currentState!.validate()` akan mengeksekusi semua fungsi `validator` pada seluruh field form di dalam subtree secara otomatis. Jika ada satu saja field yang menghasilkan string galat, form langsung menandai field tersebut dengan warna merah dan menampilkan pesan error di bawahnya, serta mengembalikan nilai boolean `false`. Dialog ringkasan hanya akan dimunculkan jika `validate()` mengembalikan nilai `true`.
   * **Contoh Nilai yang Ditolak**: String yang hanya berisi spasi kosong seperti `"   "` atau `"     "`.
   * **Mengapa jenis input atau papan ketik saja belum cukup?**: Mengatur tipe keyboard (seperti `keyboardType: TextInputType.text`) hanya mengubah tampilan tata letak tombol pada keyboard virtual perangkat pengguna, namun tidak membatasi maupun memeriksa logika isi masukan. Pengguna tetap bisa menekan spasi berulang kali lalu menekan tombol simpan, atau memasukkan teks ratusan karakter yang merusak database. Oleh karena itu, aturan logika validasi manual via `value.trim().isEmpty` dan batas panjang karakter mutlak diperlukan untuk menjamin integritas data sebelum diproses lebih lanjut.

---

### Tugas 9

1. **Mengapa kita menggunakan `@JsonSerializable(fieldRename: FieldRename.snake)` dan `@JsonKey(includeToJson: false)` alih-alih mengirim objek `Map<String, dynamic>` mentah langsung dari widget? Jelaskan satu bug yang dicegah atau dapat dicegah oleh pendekatan ini pada model bagianmu.**

   Menggunakan kelas model bertipe kuat (`Experience`) dengan `@JsonSerializable(fieldRename: FieldRename.snake)` memisahkan logika serialisasi dari UI dan menjamin pemetaan nama properti *camelCase* di Dart (misalnya `jobTitle`, `endedAt`, `startedAt`) ke kunci JSON *snake_case* yang diharapkan DRF (`job_title`, `ended_at`, `started_at`) dilakukan secara otomatis oleh `build_runner` tanpa typo manual. Sementara itu, `@JsonKey(includeToJson: false)` mengecualikan field *read-only* yang dihasilkan server (seperti `id`, `started_at`, dan `is_ongoing`) saat melakukan `toJson()` untuk permintaan `POST`.

   **Contoh bug yang dicegah pada model `Experience`**: Jika mengirim `Map<String, dynamic>` mentah secara manual, kesalahan penulisan kunci seperti `'jobTitle'` alih-alih `'job_title'` akan diabaikan atau ditolak oleh `ExperienceSerializer`, atau mengirim nilai `id` / `started_at` kosong/tidak valid dapat menyebabkan error validasi atau perilaku tak terduga pada server. Dengan `@JsonSerializable` dan `includeToJson: false`, ketidaksesuaian nama kunci dan pengiriman field *read-only* dicegah sejak *compile-time* / *code generation*.

2. **Mengapa `Future` yang diteruskan ke `FutureBuilder` harus diinisialisasi di dalam `initState()` alih-alih langsung di dalam `build()`, dan mengapa `ApiClient` sebaiknya melempar `ApiException` daripada mengembalikan `null` pada respons HTTP non-2xx?**

   `build()` di Flutter dapat dipanggil berulang kali setiap kali widget mengalami *rebuild* (misalnya saat animasi, orientasi layar berubah, atau `setState()` dipanggil). Jika `Future` dibuat langsung di dalam `build()`, aplikasi akan mengirim permintaan HTTP baru secara terus-menerus di setiap *rebuild*, menyebabkan boros jaringan dan tampilan berkedip (*loading* berulang). Menginisialisasi `Future` sekali di dalam `initState()` memastikan permintaan jaringan hanya dikirim satu kali saat layar dibuat (dan hanya diulang secara eksplisit saat `_reload()` dipanggil).

   Sementara itu, melempar `ApiException` pada respons non-2xx membuat alur error eksplisit dan terstruktur (`statusCode` dan `message` terbawa ke `snapshot.hasError` di `FutureBuilder` maupun blok `try/on ApiException` di formulir). Jika `ApiClient` mengembalikan `null`, pemanggil tidak dapat membedakan antara "data memang kosong/tidak ada" dan "permintaan gagal karena `401 Unauthorized` atau `500 Server Error`", sehingga aplikasi tidak bisa menampilkan tombol *Retry* atau memicu *logout* otomatis saat `401`.

3. **Bandingkan `SessionAuthentication` milik Django (dari Tutorial 04/07) dengan `TokenAuthentication` milik DRF (dari Tutorial 10). Mengapa `myportfolio_mobile` menggunakan `TokenAuthentication` sementara `SessionAuthentication` tetap diaktifkan pada backend Django?**

   `SessionAuthentication` bersifat *stateful* menggunakan *cookie* sesi dan token CSRF yang dikelola otomatis oleh peramban web. Sebaliknya, `TokenAuthentication` bersifat *stateless*: klien menukar `username` + `password` melalui `/api/v1/auth/token/` untuk mendapatkan *key* token, lalu mengirimkannya pada setiap permintaan terautentikasi lewat header HTTP `Authorization: Token <key>` tanpa bergantung pada *cookie* atau CSRF.

   Aplikasi `myportofolio_mobile` memakai `TokenAuthentication` karena klien mobile native (Android/iOS) tidak memiliki mekanisme *cookie jar* dan manajemen CSRF bawaan seperti browser. Di sisi lain, `SessionAuthentication` tetap dipertahankan di urutan kedua pada `DEFAULT_AUTHENTICATION_CLASSES` agar halaman web Django dan *browsable API* yang diakses dari browser tetap berfungsi normal menggunakan sesi login web yang sudah ada.

4. **Jelaskan peran job `build` (`very_good_workflows`) dan `build_apk` dalam pipeline `.github/workflows/main.yaml` milikmu (termasuk pemeriksaan apa saja yang dijalankan `very_good_workflows` di balik layar). Mengapa berkas `*.g.dart` dimasukkan ke `.gitignore` meskipun CI membutuhkannya untuk menganalisis dan membangun aplikasi?**

   Job `build` (menggunakan `VeryGoodOpenSource/very_good_workflows/.github/workflows/flutter_package.yml@v2`) berperan sebagai gerbang CI (*Continuous Integration*) yang menjalankan langkah `setup` (`dart run build_runner build --delete-conflicting-outputs`), memeriksa format kode (`dart format`), melakukan analisis statis (`flutter analyze`), menjalankan pengujian (`flutter test`) beserta pengumpulan *coverage*, dan mengecek ambang `min_coverage`. Job `build_apk` berperan sebagai CD (*Continuous Delivery*) dengan `needs: build`, sehingga hanya berjalan jika `build` sukses; ia mengompilasi APK rilis Android (`flutter build apk --release`) dan mengunggah `app-release.apk` sebagai artefak `app-release-apk`.

   Berkas `*.g.dart` dimasukkan ke `.gitignore` karena merupakan kode turunan (*generated code*) yang bersifat deterministik dari anotasi `@JsonSerializable`, bukan kode yang ditulis manual. Mengabaikannya di Git menjaga *diff* PR tetap bersih dari ribuan baris *boilerplate* dan menghindari konflik *merge*, sementara lingkungan CI/CD maupun developer dapat menghasilkannya ulang kapan saja lewat `dart run build_runner build --delete-conflicting-outputs`.

> AI disclosure : [ristek.link/AI-DISCLOSURE-PBP](https://ristek.link/AI-DISCLOSURE-PBP)