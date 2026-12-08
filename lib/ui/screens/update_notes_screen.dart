import 'package:flutter/material.dart';

class UpdateNotesScreen extends StatelessWidget {
  const UpdateNotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Catatan Update'),
        centerTitle: true,
        backgroundColor: const Color(0xFF002B66),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildVersionCard(
              version: 'Ver.1.2.7',
              date: 'Desember 2026',
              isLatest: true,
              changes: [
                'Kolom Input Khusus FWA 199k (50 Mbps): Menambahkan kolom input terpisah di kalkulator untuk paket FWA 50 Mbps Rp 199.000 (harga sebelum PPN / Rp 220.890 incl. PPN) yang bernilai Rp 0 pada Product Mix (sama dengan kategori F0) namun tetap terhitung dalam Total SA.',
                'Penyesuaian Ambang Batas FWA (Harga Sebelum PPN): Meluruskan acuan ambang insentif FWA agar mengikuti harga dasar sebelum PPN (FWA ≥ Rp 219.000 mendapat bonus +Rp 50.000/aktivasi; FWA < Rp 219.000 masuk kategori F0).',
                'Pembaruan Panduan & Edit Histori: Menyelaraskan tabel panduan insentif dan label edit histori dengan ketentuan harga FWA sebelum PPN.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.2.5',
              date: 'November 2026',
              isLatest: false,
              changes: [
                'Fitur Baru "Peta Cluster" (KMZ Viewer per Cluster): Sales kini dapat membuka peta teknis rancangan cluster FTTH langsung dari file KMZ per cluster, lengkap dengan visualisasi titik ODP, rute kabel distribusi, dan boundary area.',
                'Dukungan Penuh Offline Caching: File KMZ dan katalog cluster disimpan di memori lokal secara otomatis sehingga seluruh peta cluster dapat dibuka di lapangan tanpa sinyal internet.',
                'Tombol Unduh Semua Cluster: Memungkinkan sales mengunduh seluruh peta cluster sekaligus sebelum turun ke lapangan.',
                'Viewer Interaktif & Buka PDF: Dilengkapi pemilih tile layer satelit hybrid/OSM, filter toggle folder layer, modal detail titik ODP dengan tombol salin koordinat dan navigasi Google Maps, serta pembuka dokumen desain PDF cluster bawaan.',
                'Pembaruan Skema Insentif November 2026: Mengadopsi penyesuaian resmi skema insentif DTD/DSA (berlaku untuk kinerja 1 November 2026, payout 15 Desember 2026).',
                'Penyesuaian Tiering Progresif OJT: Rate progresif per SA untuk AE OJT diperbarui menjadi 1–2 SA = Rp 60.000, 3–4 SA = Rp 90.000, 5–6 SA = Rp 150.000, 7–9 SA = Rp 180.000, dan ≥10 SA = Rp 200.000 (lump sum min 3 SA = 325rb & min 7 SA = 600rb tetap dipertahankan).',
                'Ambang Batas Baru FTTH Product Mix: Paket FTTH Rp 290.000–Rp 389.999 (seperti paket 299rb) kini naik ke bucket Rp 100.000, dan paket Rp 390.000–Rp 599.999 (seperti paket 399rb) masuk ke bucket Rp 125.000.',
                'Pembaruan SPV Graduation Bonus: Bonus akselerasi kenaikan jenjang Pro ke Elite (< 3 bulan) telah dinonaktifkan sesuai ketentuan terbaru, dan kolom akselerasi disembunyikan di kalkulator SPV.',
                'Proteksi Riwayat Perhitungan Lama: Nilai kalkulasi pada riwayat bulan-bulan sebelumnya (September & Oktober 2026) terlindungi dan tidak berubah nominalnya saat diedit.',
                'Proteksi Privasi Tim Sales: Fitur Data Pelanggan (Data SA) dan Data SA Tim disembunyikan dari antarmuka aplikasi guna menjaga kerahasiaan data calon pelanggan.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.2.4',
              date: 'November 2026',
              isLatest: false,
              changes: [
                'Layer "Pelanggan Terpasang" di Peta Coverage: Menampilkan seluruh titik pelanggan KMZ (KCLP) di peta coverage untuk semua anggota tim (termasuk sales/member) secara read-only.',
                'Ikon Rumah (Glyph) & Warna Bergulir Bulan Pasang: Titik pelanggan digambar berupa ikon rumah dengan pewarnaan dinamis terhadap bulan berjalan (Merah = Bulan ini, Biru Tua = 1 bulan lalu, Pink = 2 bulan lalu, Cokelat = 3 bulan lalu, Abu-abu = > 3 bulan lalu atau tanpa tanggal).',
                'Rendering Kanvas Berkinerja Tinggi: Menggunakan single CustomPainter dan viewport culling pada peta sehingga ribuan titik tetap bergerak mulus di 60 FPS tanpa lag.',
                'Filter Fleksibel Nama Sales & SPV: Dilengkapi dropdown filter sales dan SPV serta tombol toggle kategori bulan pasang di panel layer peta.',
                'Inspector Sheet & Aksi Cepat: Mengetuk ikon rumah membuka lembar rincian pelanggan (ID, Alamat, Paket, Tanggal Pasang, Sales, SPV, TSC, Koordinat, Jarak) dengan tombol Salin ID, Salin Koordinat, dan Navigasi Google Maps.',
                'Perbaikan Legenda Homepass: Meluruskan deskripsi warna titik Homepass agar sesuai teknologi aktual (Ungu = Area FTTH fiber optik, Orange = FWA Outdoor, Hijau = FWA Indoor/Outdoor).',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.2.3',
              date: 'November 2026',
              isLatest: false,
              changes: [
                'Impor Master Pelanggan KCLP di Aplikasi: Superadmin kini dapat mengimpor file KMZ/KML instalasi manajemen langsung dari Panel Superadmin tanpa perlu terminal atau script Python.',
                'Background Isolate & Streaming Parser XML: Ekstraksi KMZ dan pembacaan KML dijalankan di latar belakang (isolate) dengan batas hingga 50 MB tanpa membuat UI macet.',
                'Proteksi Privasi Tingkat Tinggi: Kolom rahasia seperti Serial Number ONT/SIM, WO ID, SO Number, Create Time, dan Close Time dibuang di HP sebelum data dikirim ke server.',
                'Dialog Pratinjau Agregat: Menampilkan angka statistik batch lengkap (jumlah KCLP, duplikat, rincian per TSC, rentang tanggal) tanpa membocorkan nama atau alamat pelanggan.',
                'Batching 500 Baris & Penanganan Gangguan Jaringan: Pengiriman bertahap per 500 baris dengan indikator progres dan opsi Coba Lagi yang melaporkan jumlah baris yang sudah tersimpan.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.2.2',
              date: 'November 2026',
              isLatest: false,
              changes: [
                'Cadangan Online Data SA & Riwayat Insentif (SQLite v9): Pencadangan otomatis data pelanggan (sa_customers) dan riwayat insentif (incentive_records) ke Supabase setelah persetujuan sales, lengkap dengan fitur restore saat ganti HP.',
                'Pengaturan Cadangan Online & Indikator Sinkron: Saklar kontrol cadangan online di Info Pengguna serta indikator status Tersinkron / Belum tersinkron (N) di layar Data SA dan Histori.',
                'Layar Data SA Tim (Read-Only): Menu khusus SPV, TSC, Admin, dan Superadmin untuk memantau daftar pelanggan tim dengan pencarian cepat, filter per sales, tombol Telepon/WhatsApp, dan Navigasi.',
                'Kartu Pencapaian Bulan Ini & Simulasi Tier: Ringkasan capaian bulan berjalan di Dashboard sales (offline) dilengkapi Simulasi selisih aktivasi SA menuju tier insentif berikutnya.',
                'Pencapaian Tim Bulan Ini & Proteksi Nominal: Ringkasan jumlah aktivasi per sales di Rekap Tim (tanpa nominal rupiah bagi SPV/TSC/Admin) serta rincian nominal khusus Superadmin.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.2.1',
              date: 'November 2026',
              isLatest: false,
              changes: [
                'Master Pelanggan KCLP ("Pelanggan Saya"): Pemilihan pelanggan langsung dari daftar instalasi milik sales sendiri (SQLite v8) dengan autofill Customer ID, alamat, paket, dan koordinat GPS.',
                'Saran RVAI Otomatis (H+7): Rekomendasi otomatis pelanggan yang jatuh tempo kunjungan RVAI (7 hari pasca-instalasi) dan belum pernah dikunjungi, lengkap dengan tambah cepat ke target hari ini.',
                'Klaim Nama Sales & Monitoring Kepatuhan RVAI: Klaim mandiri nama sales KMZ satu kali, kartu status Data Master Pelanggan di Panel Superadmin, dan Ringkasan Kepatuhan RVAI per Sales di Rekap Tim.',
                'Integrasi Otomatis Google Form ➔ Supabase: Jawaban Google Form otomatis memperbarui status menjadi Sudah Visit & Form Terisi ✓ melalui Edge Function visit-form-webhook dan trigger pencocokan dua arah.',
                'Filter "Belum isi Form" & Ringkasan Jawaban: Filter cepat target yang belum mengisi Google Form, tampilan detail jawaban form & foto bukti Google Drive di Aktivitas Harian maupun Rekap Tim (Read-Only).',
                'Manajemen Email Form Alias di SuperAdmin: Pengaturan email Google alternatif per sales (Atur Email Form) dengan pencocokan ulang otomatis serta kartu pantauan Jawaban Form Tanpa Pasangan.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.2.0',
              date: 'November 2026',
              isLatest: false,
              changes: [
                'Aktivitas Harian Visit (RVAI / Dismantle / Unpaid): Modul perencanaan, pelacakan status (Belum Visit, Sudah Visit, Follow-up), dan navigasi target kunjungan harian 100% offline-first (SQLite v7).',
                'Peta Visit 3 Layer & Integrasi Google Form: Visualisasi peta interaktif berlayer warna (RVAI hijau, Dismantle merah, Unpaid kuning), dukungan input lokasi GPS/Shareloc WhatsApp, dan prefill otomatis Google Form.',
                'Sinkronisasi Otomatis & Pemulihan Cloud: Push batch otomatis ke Supabase (idempoten berdasarkan client_id) serta fitur restore otomatis saat ganti perangkat.',
                'Role SPV / TSC & Rekap Tim (Read-Only): Penambahan role SPV dan TSC yang dapat memantau rekap seluruh tim tanpa hak ubah/hapus, serta manajemen promosi role langsung dari Panel Superadmin.',
                'Ekspor CSV Google My Maps: Fitur berbagi file CSV per kategori berkoordinat lengkap untuk di-import langsung ke layer Google My Maps.',
                'Pengamanan RPC & Sinkronisasi Versi Global (v1.2.0): Penguncian hak eksekusi fungsi make_superadmin dan keseragaman versi rilis v1.2.0.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.1.1',
              date: 'Oktober 2026',
              isLatest: false,
              changes: [
                'Panel Kontrol Superadmin di Aplikasi: Layar khusus Superadmin untuk memantau seluruh anggota tim terdaftar, melihat statistik status akses (Pending, Aktif, Dicabut), dan kontrol persetujuan sales 1-tap.',
                'Aktivasi & Rotasi Kode Akses Tim: Pembaruan kode akses tim pendaftaran sales baru langsung dari aplikasi tanpa perlu membuka database Supabase.',
                'Keamanan & RLS Superadmin: Integrasi fungsi security definer is_superadmin() bebas rekursi dan RPC terproteksi (admin_update_member_status & admin_update_access_code).',
                'Otomatisasi Akun Pertama: Pendaftaran pertama di database secara otomatis dipromosikan menjadi Superadmin dan langsung disetujui (Approved).',
                'Sinkronisasi Versi Global (v1.1.1): Pembaruan versi di seluruh installer Windows, bundle APK Android, dan konfigurasi metadata.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.1.0',
              date: 'Oktober 2026',
              isLatest: false,
              changes: [
                'Coach v2 (Offline & Deterministik): Implementasi arsitektur Coach cerdas 100% offline tanpa network/API key, routing intent berbasis pembobotan token & fuzzy matching, pembersihan teks normalisasi slang lapangan.',
                'Katalog Paket Single Source of Truth: Katalog 20 paket terpusat (PackageCatalog) dengan pemetaan dinamis kode bucket insentif (IncentiveBucket).',
                'Fitur Lapangan Pintar: Target Coach Engine (simulasi lompatan multiplier, Best Product Mix, Daily Pace), Location Decision Engine (evaluasi GPS homepass & sinyal RF), dan skrip penjualan data-driven dari JSON.',
                'Audit Log Offline & Proteksi Privasi: Penyimpanan riwayat log coach di SQLite lokal dengan sensor otomatis deret angka >= 8 digit.',
                'Standardisasi Versi Rollover (Ver.1.1.0): Penerapan aturan digit maksimal 9 per segmen patch (1.0.9 -> 1.1.0).',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.0.9',
              date: 'Oktober 2026',
              isLatest: false,
              changes: [
                'Penyempurnaan Engine Perhitungan Insentif AE Pro & AE Elite: Perhitungan akumulasi Progresif SA dihitung utuh kumulatif per tier dan Multiplier Bonus dikalikan langsung dengan Product Mix Base (PM Base × Multiplier).',
                'Sinkronisasi & Validasi Data Serving BTS AURA Network: Perbaikan penanganan integer overflow 36-bit NCI 5G NR pada bridge native Android (MainActivity.kt), resolusi Node ID & Sector ID multi-RAT (LTE, NR, WCDMA, GSM), serta algoritma pencocokan presisi tower BTS XL terdekat.',
                'Penyelarasan Matriks G-NetTrack & Smart RF Analyzer: Penyelarasan pembacaan parameter RF (RSRP, RSRQ, SINR, CQI, RSSI, TA) 100% konsisten antara Tab Analisis Cerdas, Matriks G-NetTrack, Riwayat Sel, dan Live HUD Peta.',
                'Katalog Paket Produk Interaktif: Penambahan tab / modul Package Catalog lengkap dengan detail benefit, pricing, dan kategori skema insentif.',
                'Pembaruan Build Toolchain Android: Upgrade Gradle ke 8.14, Android Gradle Plugin (AGP) ke 8.11.1, dan Kotlin Gradle Plugin ke 2.2.20 untuk performa maksimal dan stabilitas build.',
                'Konsolidasi & Sinkronisasi Kode: Penggabungan fitur Team Login Supabase (Access Gate, Grace Period Offline 7 Hari) dengan perbaikan engine kalkulator terverifikasi 100% lulus 45 unit test.',
                'Sinkronisasi Versi Global (Ver.1.0.9): Pembaruan versi di seluruh installer Windows, bundle APK Android, dan konfigurasi metadata.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.0.8',
              date: 'Oktober 2026',
              isLatest: false,
              changes: [
                'Fitur Team Login & Access Gate: Autentikasi tim berbasis Supabase dengan kontrol akses terpusat dan aman.',
                'Aktivasi Kode Akses Tim: Pendaftaran mandiri anggota tim dengan validasi kode akses tim terenkripsi bcrypt (pgcrypto).',
                'Masa Tenggang Offline (Grace Period 7 Hari): Aplikasi tetap 100% dapat digunakan di lapangan tanpa koneksi internet selama 7 hari berturut-turut.',
                'Proteksi Sesi Anti-Auto-Signout: Kegagalan koneksi jaringan offline tidak pernah membatalkan sesi login user secara otomatis.',
                'Manajemen Akun di Profil Pengguna: Menu Akun & Keamanan Tim di Info Pengguna untuk melihat email login, ganti password, dan logout aman.',
                'Fitur Ganti Password Terproteksi: Pengubahan kata sandi akun sales dengan verifikasi wajib kata sandi lama.',
                'Deteksi Status Akun Real-Time: Layar responsif untuk status Akses Dicabut (Revoked) dan Peringatan Verifikasi Online saat masa offline habis.',
                'Isolasi Keamanan Kredensial (.env): Anon Key & Supabase URL tidak lagi disimpan di kode sumber, melainkan di-inject saat proses build kompilasi.',
                'Sinkronisasi Versi Global (Ver.1.0.8): Pembaruan label versi di seluruh modul, installer Windows, dan package Android.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.0.7',
              date: 'September 2026',
              isLatest: false,
              changes: [
                'Native Android Telephony & WiFi Bridge: Implementasi lengkap MethodChannel di MainActivity (Kotlin) untuk pembacaan real-time sinyal seluler LTE/5G NR/WCDMA/GSM, SIM Slot (SubscriptionManager), Traffic Stats, dan info WiFi/DHCP.',
                'Initial Permission Onboarding: Otomatis meminta izin Lokasi Akurat (ACCESS_FINE_LOCATION) dan Status Telepon (READ_PHONE_STATE) saat aplikasi pertama kali dibuka/diinstal agar semua modul analisa jaringan langsung berfungsi.',
                'Tombol Interaktif Izin Sinyal: Tombol perizinan cepat "Berikan Izin Sinyal & Lokasi" di kartu pemantauan sinyal & G-NetTrack Analyzer jika izin belum aktif.',
                'AURA Sales AI Coach: Asisten cerdas dual-engine (Gemini 2.5 Flash + Offline Rule Engine) untuk analisis KPI, strategi penutupan sales, dan rekomendasi target.',
                'Cellular Telephony & RF Signal Diagnostics: Monitoring sinyal seluler live (RSRP, RSRQ, SINR), kalkulator EARFCN (Band 3 & Band 40), pemisahan eNodeB/Cell ID, Speed Test, dan Drive Test GPS logging.',
                'GIS Maps 380 Tower BTS XL: Peta interaktif lengkap dengan 380 titik BTS XL, visualisasi warna hex asli KMZ, dan filter status operasional.',
                'Dissolved Coverage 24 Kecamatan: Poligon jangkauan FWA/FTTH terpadu per kecamatan tanpa sekat kotak-kotak grid (SPV area dieliminasi).',
                'Homepass Target Bangunan Prioritas: Visualisasi titik bangunan kategori A, B, C, D dengan performa 60 FPS menggunakan GPU Canvas rendering dan background isolate parsing.',
                'Pencarian Koordinat & ShareLoc WhatsApp / Google Maps: Input desimal Lat/Long, DMS, deteksi otomatis link Google Maps (goo.gl), pesan ShareLoc WhatsApp, tombol tempel cepat, auto fly-to kamera, serta shortcut "Input SA".',
                'Toggle Switch Floating & Quick Layer Control: Kontrol saklar cepat ON/OFF untuk Coverage dan Homepass di floating bar.',
                'Peningkatan Stabilitas & UI Fixes: Eliminasi RenderFlex overflow dan optimasi build MSVC Windows Desktop.',
                'Sinkronisasi Versi Global (Ver.1.0.7): Pembaruan label versi di semua banner header, footer, drawer, dan dialog info aplikasi.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.0.6',
              date: 'September 2026',
              isLatest: false,
              changes: [
                'Pembaruan Nama Aplikasi Resmi: DSA XL Satu Handbook.',
                'Dashboard Baru XLSMART: Header gradient interaktif, greeting identitas sales, dan quick shortcut profil.',
                'Kartu Attendance (Absensi Kerja Sales): Indikator My Attendance dan Min Attendance (25 hari) yang dapat disesuaikan.',
                'Ringkasan KPI Real-Time: Panel Leads, Sales, dan SA Paid terintegrasi otomatis dengan database lokal.',
                'Grid 8 Quick Actions: Akses cepat ke POS, Apartment, Home Complaint, Lead, Building ID, Sales, DSA Dashboard, dan Homepass.',
                'Panel My Sales Pipeline: Pelacakan status SO Created, WO Created, dan SA Installation dengan filter bulan & tahun.',
                'Navigasi Utama 6 Tab: Dashboard, Kalkulator Insentif, Paket Jualan, Data SA, Histori Insentif, dan Panduan Skema.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.0.5',
              date: 'September 2026',
              isLatest: false,
              changes: [
                'Penambahan Screen Baru: Katalog Paket Jualan Sales XL Satu (Launch 19 September 2026) pada menu navigasi utama.',
                'Katalog 5 Kategori Tab: Internet Only (FTTH & FWA), FMC Kuota HP Sekeluarga, Advance Pay (PXGY Bayar 3 Dapat 4), Combo TV (FM Footprint), dan S&K + Kode OWS.',
                'Fitur Toggle Simulasi PPN 11% untuk menghitung harga bersih tagihan bulanan pelanggan secara instan.',
                'Fitur Pencarian Paket Cepat berdasarkan nama, kecepatan (Mbps), atau tipe jaringan.',
                'Tombol "Salin Rincian Penawaran (WhatsApp)" untuk menyalin format pesan promosi rapi siap kirim ke calon pelanggan.',
                'Panduan aktivasi OTT Vidio & Catchplay+ serta tabel referensi kode bundling OWS untuk sales.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.0.4',
              date: 'September 2026',
              isLatest: false,
              changes: [
                'Penambahan titik Pin Lokasi & Peta Interaktif (OpenStreetMap & GPS) pada Data SA Pelanggan tanpa API key berbayar.',
                'Fitur Navigasi Cepat: Dialog pratinjau peta dalam aplikasi dan integrasi buka di Google Maps eksternal.',
                'Penambahan kontak No. HP Utama & HP Alternatif pada pelanggan dengan tombol panggil telepon dan WhatsApp langsung.',
                'Penyimpanan database SA 100% offline lokal dengan penghapusan nomor KTP demi privasi dan keamanan data.',
                'Penambahan modul Panduan Skema Supervisor (SPV) September 2026 (Basic Fee, Bonus KPI, Survival Rate, Graduation Bonus, Monthly Performance Bonus).',
                'Screen baru Info Pengguna (Nama Sales & Sales Code) dengan Virtual ID Card dan penyimpanan lokal persisten.',
                'Penyematan identitas resmi "XL SATU CILACAP · TSC PIPIN" pada antarmuka aplikasi.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.0.3',
              date: 'September 2026',
              changes: [
                'Implementasi skema kalkulator SPV September 2026 (Basic Fee Rp 4.5jt, Bonus KPI, Survival, Graduation & Monthly Performance).',
                'Pembaruan fitur edit histori insentif dan sinkronisasi data.',
                'Penyempurnaan kalkulasi multiplier dan unit tests.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.0.2',
              date: 'September 2026',
              changes: [
                'Penambahan fitur Edit Histori Insentif.',
                'Perbaikan bug pada layar kalkulator.',
                'Penambahan label versi pada footer.',
              ],
            ),
            const SizedBox(height: 16),
            _buildVersionCard(
              version: 'Ver.1.0.1',
              date: 'September 2026',
              changes: [
                'Rilis awal aplikasi DSA Incentive Tracker.',
                'Fitur kalkulasi insentif otomatis berdasarkan skema D2D.',
                'Penyimpanan histori pencapaian lokal menggunakan SQLite.',
                'Dukungan lintas platform (Web dan Mobile).',
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVersionCard({
    required String version,
    required String date,
    required List<String> changes,
    bool isLatest = false,
  }) {
    return Card(
      elevation: isLatest ? 3 : 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: isLatest
            ? const BorderSide(color: Color(0xFF002B66), width: 1.5)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      version,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF002B66),
                      ),
                    ),
                    if (isLatest) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF002B66),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          'TERBARU',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                Text(
                  date,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
            const Divider(height: 24),
            ...changes.map(
              (change) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      '• ',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFFF15A24),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        change,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade800,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
