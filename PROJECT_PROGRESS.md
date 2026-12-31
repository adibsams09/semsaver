# PROJECT_PROGRESS.md — SemSaver (dahulu MyBudget, kemudian PocketFlow)

Kemas kini terakhir: 31 Disember 2026 (nama & logo SemSaver — analyze bersih, 375 ujian lulus; semakan telefon belum direkod)

Nota: catatan lama di bawah mengekalkan nama app pada tarikh itu (MyBudget / PocketFlow).

## Ringkasan status

| Fasa | Perkara | Status |
|---|---|---|
| 0 | Audit projek sedia ada | ✅ Selesai (25/11/2026) |
| 0.5 | Persediaan: Git, warna, struktur folder, dokumen | ✅ Selesai |
| 1 | Skema DB + RLS, Supabase Auth, pendaftaran pelajar, profil | ✅ Aplikasi berjalan pada emulator & bersambung ke Supabase (26/11/2026); keputusan 5 ujian manual belum direkod |
| 2 | Dashboard pelajar + Allowance Tracker, Semester Overview, Insights, Savings, Survival Mode + borang input minimum | ✅ Disahkan 27/11/2026: analyze bersih, 33 ujian lulus, 7 ujian manual lulus di telefon |
| 3 | Transaksi CRUD, bajet bulanan, amaran dalam aplikasi, rekod berulang + pengesanan corak, kategori sendiri | ✅ Disahkan 28/11/2026: migration 0002 dijalankan, analyze bersih, 48 ujian lulus, ujian manual lulus di telefon |
| 4 | Shared Expense Calculator, skrin terperinci Survival Mode & Insights, notifikasi sistem Android | ✅ Disahkan 30/11/2026: migration 0003, analyze & test lulus, notifikasi sistem & ujian manual lulus di telefon |
| 4.5 | Kebolehgunaan — K1: Quick Add, butang pintas, cadangan kategori, elaun auto-renew, salin bajet automatik, wizard tetapan, butang "+", borang dipermudah · K2: skrin penuh (Savings, Allowance, Semester, laporan bulanan/Reports, kad Bajet) | ✅ Disahkan 30/11/2026: migration 0004 dijalankan, analyze bersih, 83 ujian lulus, ujian manual lulus di telefon |
| 4.6 | Padam elaun (pilihan padam rekod pendapatan), padam pelan semester, padam kategori sendiri, "Reset all my data" | ✅ Disahkan 01/12/2026: migration 0005 dijalankan, analyze/test & ujian telefon lulus (dilaporkan pembangun) |
| 5 | Literasi kewangan: 8 artikel BM + kuiz, kemajuan, tip untuk anda (simpanan & laporan siap dalam 4.5) | ✅ Disahkan 01/12/2026 (dilaporkan pembangun: Fasa 5 lulus) |
| 5.1 | Bajet automatik (allowance + semester plan − simpanan sasaran, peratus disesuaikan ikut corak belanja) + 4 topik pelaburan jangka panjang | ✅ Berfungsi di telefon 03/12/2026 (analyze bersih, 138 ujian lulus) |
| 5.2 | Sasaran simpanan bulanan (cadangan 10%, had munasabah, amaran) + unjuran simpanan hujung semester | ✅ Berfungsi di telefon 03/12/2026 (analyze bersih, 138 ujian lulus) |
| 5.3 | Semester plan: tiada bahagian wang (PTPTN melalui Allowance), kos tetap wajib, bil bulanan | ✅ Berfungsi di telefon 03/12/2026 (analyze bersih, 138 ujian lulus) |
| 6 | Kemas kod, Privacy & security (tukar kata laluan, padam akaun), ujian pengasingan 12 jadual, panduan Forgot password | ✅ Berfungsi di telefon 07/12/2026 (analyze bersih, 148 ujian lulus; tukar kata laluan & padam akaun ujian OK). Forgot password = tugasan terakhir |
| 6.1 | "Your plan" sebagai kad utama Home, nombor penting diserlahkan, carta belanja ikut hari/minggu | ✅ Berfungsi di telefon 07/12/2026 (analyze bersih, 148 ujian lulus) |
| 7 | Persediaan UAT, borang SUS, panduan APK, dokumentasi Bab 4 & panduan pengguna | 🟡 Dokumen siap (07/12/2026) — UAT dengan responden belum dijalankan |

## Hasil audit Fasa 0 (ringkas)
- Projek asal ialah prototaip UI (`lib/` + `pubspec.yaml` sahaja, ~1,900 baris), tiada folder `android/`.
- Tiada Supabase, tiada pengesahan sebenar (butang Log in / Sign up terus masuk aplikasi).
- Semua data ditulis terus dalam kod (nama, baki, transaksi, carta).
- Butang Save transaction, penapis, carian, menu Profile tidak berfungsi.
- Kategori generik (7), tiada kategori pendapatan.

## Fasa 1 — siap
- [x] Git checkpoint sebelum perubahan
- [x] Palet warna jenama (#073F30, #126C51, #B8F02B, #F5F8F3, #657F75)
- [x] Ganti `withOpacity` (deprecated) dengan pemalar ARGB
- [x] Skema penuh 11 jadual + RLS + trigger (`supabase/migrations/0001_initial_schema.sql`)
- [x] Ujian RLS tempatan pada PostgreSQL 16 (lulus — lihat `supabase/tests/`)
- [x] Supabase Auth: daftar, log masuk, log keluar, sesi automatik (AuthGate), reset kata laluan (kod OTP)
- [x] Welcome Screen dengan identiti pelajar
- [x] Pendaftaran pelajar: nama, email, universiti (cadangan + taip bebas), program, tahun, semester, sumber kewangan
- [x] Validasi borang
- [x] Skrin Profile guna data sebenar + Edit Profile
- [x] Home menunjukkan nama pelajar sebenar
- [x] Ujian unit (validators, model profil) dan ujian widget
- [x] `flutter test`: 13/13 lulus (dijalankan oleh pembangun, 25/11/2026)
- [x] `flutter analyze`: 24 isu jenis *info* (tiada error/warning) — semua dibetulkan; perlu dijalankan semula untuk sahkan 0 isu
- [ ] **Belum disahkan:** larian pada Android dengan Supabase sebenar

## Fasa 2 — kod siap (26/11/2026)
Skop diluluskan: Pilihan A (dashboard + borang input minimum), tempoh elaun = tarikh terima → tarikh elaun seterusnya, ambang Survival Mode 85% / 50%.
- [x] Dashboard Home guna data Supabase sebenar (tiada data palsu)
- [x] Student Allowance Tracker (baki, belanja, % guna, had harian, elaun lewat)
- [x] Semester Financial Overview (hari berbaki, % berlalu, had harian/mingguan)
- [x] Student Spending Insights (6 kumpulan kategori pelajar, donut, insight ≥3 transaksi, banding bulan lepas)
- [x] Student Savings Goals (3 sasaran aktif, progress, tambah simpanan, templat pelajar)
- [x] Student Survival Mode (Healthy/Caution/Survival/Critical, cadangan kurangkan kategori bukan keperluan)
- [x] Ringkasan bulan ini (pendapatan, perbelanjaan, beza) + 5 transaksi terkini
- [x] Borang: Tambah transaksi (simpan ke DB), Tetapan elaun (+ rekod sebagai pendapatan), Pelan semester (pratonton langsung), Sasaran simpanan, Tambah simpanan
- [x] Empty state, loading, ralat + Try again, tarik-untuk-refresh
- [x] Ujian unit formula (`test/finance_calculator_test.dart`, `test/money_test.dart`)
- [x] Disahkan: `flutter analyze` bersih, `flutter test` 33/33, 7 ujian manual lulus pada telefon (27/11/2026)
- [x] Pembetulan selepas ujian: pendapatan lain (part-time, keluarga) dalam tempoh elaun kini menambah baki elaun

## Fasa 3 — kod siap (27/11/2026)
Diluluskan: notifikasi dalam aplikasi sahaja (1A), berulang bulanan + mingguan, pengesanan corak, migration 0002.
- [x] Migration `0002_recurring_transactions.sql` + ujian SQL tempatan (`supabase/tests/phase3_test.sql`, output disimpan)
- [x] **Pembetulan keselamatan** ditemui semasa ujian: pautan `recurring_id`, `shared_expense_id`, `income_transaction_id`
      kini disahkan milik pelajar yang sama (trigger), kerana foreign key tidak menyemak pemilikan
- [x] Tab Transactions: data sebenar, pemilih bulan, jumlah bulan, penapis jenis/kategori, carian, dikumpul ikut tarikh, ketik untuk edit
- [x] Edit & padam transaksi (dialog pengesahan); amaran jika dipautkan ke elaun atau dijana oleh rekod berulang
- [x] Tab Budget: had bulanan keseluruhan + bajet kategori, bar kemajuan (hijau/kuning/merah), baki/terlebih, salin dari bulan lepas, perbelanjaan tanpa bajet
- [x] Amaran dalam aplikasi (loceng + bilangan belum baca, skrin Notifications, tanda dibaca): bajet 80% / 100% / terlebih, elaun rendah (Survival/Critical), sasaran simpanan & semester tamat ≤ 7 hari; tiada pendua (`dedupe_key`)
- [x] Rekod berulang (mingguan/bulanan): pilihan "Repeat" dalam borang transaksi, senarai, edit, jeda/sambung, padam; direkod automatik semasa aplikasi dibuka (maks 12 sekali gus, tiada pendua)
- [x] Pengesanan corak berasaskan peraturan: kategori sama, jumlah ±10%, hari ±3 dalam 2 bulan lepas → cadangan
- [x] Kategori sendiri dari borang transaksi
- [x] Menu Profile: Monthly budget, Recurring transactions, Notifications kini berfungsi
- [x] Ujian unit baharu: `test/phase3_logic_test.dart` (14 ujian)
- [x] Disahkan oleh pembangun (28/11/2026): migration 0002 di Supabase, `flutter analyze`, `flutter test` 48/48, ujian manual di telefon
- [x] Pembetulan selepas ujian: skrin gelap selepas padam bajet → pengesahan & padam dipindahkan dari bottom sheet ke skrin Budget
- [x] Pembetulan analyze: import hilang dalam ujian, `!` tidak perlu

## Fasa 4 — kod siap (29/11/2026)
Diluluskan: notifikasi sistem Android (Pilihan A, tempatan), peringatan harian 9:00 malam, digabung dalam Fasa 4, migration 0003, skrin terperinci.
- [x] Migration `0003_notifications_and_utilities.sql` + ujian SQL tempatan (`supabase/tests/phase4_test.sql`, output disimpan)
- [x] Shared Expense Calculator: 8 jenis, jumlah ÷ peserta (2–50) secara langsung, pembundaran sen yang tepat, simpan bahagian sendiri sebagai expense sekali sahaja, sejarah + padam
- [x] Survival Mode detail: status, unjuran (purata harian, tarikh wang habis, kekurangan), keperluan vs kehendak, cadangan potong kategori bukan keperluan, penafian
- [x] Spending Insights detail: belanja & purata harian bulan ini, kategori tertinggi, banding bulan lepas (hari yang sama), keperluan vs kehendak, prestasi bajet, trend semester bulanan, kumpulan kategori
- [x] Notifikasi sistem Android: amaran baharu dipaparkan di bar status; peringatan harian (lalai 9:00 PM); 8:00 AM sehari sebelum rekod berulang; 9:00 AM sehari sebelum sasaran simpanan; 7 hari sebelum semester tamat
- [x] Skrin Notification settings (hidup/mati, peringatan harian, masa, ujian notifikasi); permintaan kebenaran kali pertama dengan penerangan
- [x] Pakej: `flutter_local_notifications` (>=20 <23), `timezone`; Android: desugaring, receiver, `RECEIVE_BOOT_COMPLETED`, `INTERNET`; label aplikasi "MyBudget"
- [x] Ujian unit baharu: `test/phase4_logic_test.dart`
- [x] Disahkan oleh pembangun (30/11/2026): migration 0003, analyze, test, notifikasi ujian berjaya, 7 ujian manual lulus

## Fasa 4.5 — Kumpulan 1 kod siap (30/11/2026)
Sebab: maklum balas pembangun — terlalu banyak input manual; kad Home tidak boleh diterokai.
Diluluskan: dua kumpulan, peratus cadangan bajet, satu butang "+", migration 0004.
- [x] Migration `0004_allowance_auto_renew.sql` + ujian SQL tempatan (output disimpan)
- [x] **Quick Add** (2 ketikan): jumlah + 6 kategori paling kerap; penerangan/tarikh pilihan; Undo; "Full form"
- [x] **Butang pintas**: penerangan + jumlah + kategori sama ≥ 3 kali dalam 30 hari → butang 1-ketik di Home
- [x] **Cadangan kategori**: belajar daripada sejarah pelajar, kemudian kata kunci BM/BI (cth. grab → Transportation)
- [x] **Elaun auto-renew**: tempoh baharu dicipta automatik (tempoh sama: bulanan atau bilangan hari), rekod pendapatan dipautkan jika asal direkod sebagai pendapatan; maks 3 sekali gus; tiada pendua
- [x] **Salin bajet automatik** ke bulan baharu (sekali sebulan; penanda dalam profil supaya bajet yang sengaja dipadam tidak dipulangkan)
- [x] **Wizard tetapan awal** 3 langkah (elaun → semester pilihan → bajet dicadangkan)
- [x] **Butang "+"** tunggal di Home (Expense / Income / Split) menggantikan 4 butang pantas
- [x] Borang dipermudah: medan jarang digunakan dilipat ("More details" / "More options")
- [x] Ujian unit baharu: `test/phase45_logic_test.dart`
- [x] `flutter analyze` bersih & 83 ujian lulus (diuji bersama K2, 30/11/2026)
- [x] Migration 0004 dijalankan (30/11/2026)

## Fasa 4.5 — Kumpulan 2 kod siap (30/11/2026)
Skrin penuh untuk kad Home. Tiada perubahan pangkalan data dan tiada dependency baharu.
- [x] **Reports (tab 4) kini data sebenar**: pemilih bulan, pendapatan/perbelanjaan/baki, donut ikut kategori (6 teratas + Others), perbelanjaan harian, pendapatan vs perbelanjaan 6 bulan, sumber pendapatan, kemajuan simpanan
- [x] **Savings Goals**: senarai penuh (aktif + selesai) dan skrin butiran: cincin kemajuan, simpanan mingguan diperlukan, tambah simpanan, edit, tanda selesai/buka semula, padam sasaran, sejarah sumbangan + padam sumbangan
- [x] **Allowance**: skrin butiran — kad elaun, transaksi dalam tempoh semasa, sejarah elaun (12 terakhir)
- [x] **Semester**: skrin butiran — pecahan pelan, carta perbelanjaan mingguan (yuran pengajian/penginapan dikecualikan), senarai bulanan
- [x] **Kad Bajet baharu di Home**: bajet keseluruhan + 3 kategori paling tinggi peratusnya; ketik → tab Budget
- [x] Kad Home boleh diketik: Allowance → butiran, Semester → butiran, Bajet → tab Budget, Ringkasan bulan → Reports, Savings → senarai/butiran sasaran
- [x] Menu Profile: Allowance, Savings goals
- [x] Carta ringkas tanpa pakej luar (`lib/widgets/simple_bar_chart.dart`); logik laporan tulen dengan ujian (`lib/utils/report_calculator.dart`, `test/phase45_group2_test.dart`)
- [x] Ujian manual K2 di telefon: pembangun melaporkan semua langkah berjaya (30/11/2026)
- [x] `flutter analyze`: No issues found · `flutter test`: 83 ujian lulus (30/11/2026, pada komputer pembangun)
- [x] Migration 0004 dijalankan di Supabase (disahkan pembangun 30/11/2026)

## Fasa 4.6 — kod siap (30/11/2026)
Sebab: pembangun bertanya cara memadam elaun, pelan semester dan semua data tetapan sendiri.
Diluluskan: padam rekod pendapatan elaun bersama (kotak ditanda secara lalai), migration 0005, padam akaun ditangguh ke Fasa 6.
- [x] Migration `0005_delete_and_reset.sql`: fungsi `delete_allowance_period` & `reset_my_data` (security invoker → RLS kekal; satu transaksi). Ujian SQL tempatan lulus: `supabase/tests/phase46_test_output_2026-11-30.txt`
- [x] **Padam elaun** (skrin Allowance: butang + menu pada sejarah). Kotak "Also delete its income record" ditanda secara lalai; perbelanjaan tidak dipadam. Jika elaun terbaharu dipadam, auto-renew elaun sebelumnya dimatikan supaya ia tidak dicipta semula
- [x] **Padam pelan semester** (skrin Semester). Elaun & transaksi kekal (pautan elaun dikosongkan oleh DB)
- [x] **My categories** (Profile): tambah / padam kategori sendiri. Kategori yang masih digunakan oleh transaksi atau rekod berulang tidak boleh dipadam (DB menghalang; mesej mesra dipaparkan). Bajet kategori itu dipadam bersama
- [x] **Reset all my data** (Profile): taip `RESET` untuk sahkan; padam 11 jenis rekod; akaun & profil kekal; wizard tetapan muncul semula
- [x] Ujian unit: `test/phase46_test.dart`
- [x] Disahkan 01/12/2026: migration 0005 dijalankan di Supabase; pembangun melaporkan semua ujian (analyze, test, ujian telefon) berjaya
- Ditangguh: **padam akaun** sepenuhnya → Fasa 6 (perlu cara selamat tanpa service role key dalam aplikasi; berkait PDPA 2010)

## Fasa 5 — Literasi Kewangan, kod siap (01/12/2026)
Diluluskan: kandungan BM, kad Home + menu Profile, 4 kumpulan topik. Tiada migration (jadual `quiz_results` sudah wujud sejak 0001). Tiada dependency baharu.
- [x] 8 artikel BM (2 setiap kumpulan): Asas Bajet Pelajar, Keperluan vs Kehendak, Urus Wang PTPTN, Dana Kecemasan, Menyimpan untuk Sasaran, Jimat di Kampus, BNPL & Hutang, Penipuan Kewangan & Akaun Keldai (`lib/content/learn_content.dart`)
- [x] 40 soalan kuiz (5 setiap topik) dengan penerangan selepas setiap jawapan; susunan pilihan dirawakkan setiap cubaan
- [x] Lulus ≥ 60% = topik lengkap; skor terbaik & bilangan cubaan dari `quiz_results`
- [x] Skrin Learn (kemajuan, kumpulan topik), skrin artikel (isi penting, sumber — tekan untuk salin pautan), skrin kuiz (keputusan disimpan; cuba lagi)
- [x] Kad **Learn** di Home dengan "Tip untuk anda" berdasarkan data pelajar; item Learn dalam menu Profile
- [x] Fakta disemak dengan sumber pada 01/12/2026: PTPTN (bayaran balik selepas 12 bulan tamat pinjaman, ujrah bulan ke-13), NSRC 997 (24 jam), Akta Kredit Pengguna 2025 (berkuat kuasa 1 Mac 2026), Seksyen 424B/424C Kanun Keseksaan, portal Semak Mule PDRM
- [x] Ujian unit: `test/phase5_learn_test.dart` (integriti kandungan, markah lulus, kemajuan, cadangan topik)
- [x] Disahkan 01/12/2026: pembangun melaporkan Fasa 5 lulus
- [ ] Disyorkan: penyelia menyemak kandungan artikel sebelum UAT

## Fasa 5.1 — Bajet Automatik + Pelaburan, kod siap (01/12/2026)
Sebab: maklum balas pembangun — menetapkan bajet sendiri kurang efisien; mahu topik ASNB dan pelaburan jangka panjang.
Diluluskan: auto + boleh ubah (edit → manual, "Reset to automatic", suis hidup/mati), tolak simpanan sasaran dahulu, peratus tetap kemudian ikut corak sebenar, 4 topik pelaburan, migration 0006.
- [x] Migration `0006_auto_budget.sql`: `monthly_budgets.is_auto`, `profiles.auto_budget` (+ grant lajur). Ujian SQL tempatan lulus: `supabase/tests/phase51_test_output_2026-12-01.txt`
- [x] Kalkulator tulen `lib/utils/auto_budget.dart` + ujian `test/phase51_auto_budget_test.dart`
- [x] Bajet bulan semasa dicipta/dikemas kini automatik setiap kali data dimuat semula (selepas simpan allowance, semester plan, sasaran simpanan, transaksi, dan setiap bulan baharu). Bajet yang diubah pelajar (manual) tidak pernah ditimpa
- [x] Tab Budget: kad "Automatic budget" (suis, pecahan kiraan, sasaran simpanan, amaran jika sasaran melebihi separuh wang, nota peratus), cip "Auto", "Reset to automatic" per bajet, "Reset all to automatic"; butang salin bulan lepas disembunyikan apabila auto hidup
- [x] Wizard langkah 3: "Set my budget automatically" (lalai hidup) dengan pratonton; jika dimatikan, cara manual lama kekal
- [x] Salin bajet bulan baharu: apabila auto hidup, hanya bajet manual disalin; bajet auto dikira semula
- [x] Learn: kumpulan baharu **Pelaburan Jangka Panjang** — ASNB & Unit Amanah, KWSP Sukarela & Tabung Haji, Saham ETF & Kuasa Kompaun, Kenali Skim Pelaburan Palsu (jumlah kini 12 topik, 60 soalan). Setiap artikel pelaburan berakhir dengan penafian "bukan nasihat pelaburan". Fakta disemak 01/12/2026
- [x] Pembaikan 03/12/2026 (laporan pembangun: Home papar "We could not save your changes"): langkah latar (recurring, renew, salin bajet, sync bajet auto) tidak lagi menghentikan Home jika gagal (ralat dilog di terminal); mesej ralat database kini membezakan "database needs an update" (migration belum dijalankan), kebenaran, dan ralat umum; ujian `test/error_messages_test.dart`
- [x] 03/12/2026: migration 0006 dijalankan; pembangun melaporkan bajet auto berfungsi di telefon
- [x] 03/12/2026: `flutter analyze` — No issues found; `flutter test` — 138 ujian lulus (pada komputer pembangun)

## Fasa 5.2 — Sasaran Simpanan Bulanan, kod siap (03/12/2026)
Sebab: cadangan pembangun supaya pelajar boleh tetapkan simpanan sebulan (cth RM50) dan nampak jumlah simpanan di hujung semester; app cadang nilai munasabah jika sasaran tidak masuk akal.
Diluluskan: satu sasaran berulang setiap bulan; sasaran termasuk goals; amaran + cadangan (pelajar masih boleh pilih); simpanan sebenar = pendapatan − perbelanjaan; migration 0007.
- [x] Migration `0007_monthly_savings_target.sql`: `profiles.monthly_savings_target` (NULL = ikut cadangan, ≥ 0) + grant lajur. Ujian SQL tempatan lulus: `supabase/tests/phase52_test_output_2026-12-03.txt`
- [x] Logik dalam `lib/utils/auto_budget.dart`: `savingsAdvice`, `essentialMonthlyCents`, sasaran dalam `calculateAutoBudget`, `projectSemesterSavings`; ujian ditambah dalam `test/phase51_auto_budget_test.dart`
- [x] Borang "Monthly savings target" (`savings_target_sheet.dart`): wang sebulan, anggaran keperluan, cadangan & had, amaran langsung + "Use RMx instead", "Save anyway", "Follow MyBudget's suggestion"
- [x] Kad "Monthly savings" (`savings_target_card.dart`) di tab Budget & skrin Semester: sasaran, status, unjuran hujung semester, simpanan sebenar setiap bulan (✓/✗, On track/Behind)
- [x] Kad Semester di Home: "Projected savings by the end of semester"
- [x] Kad Automatic budget: baris simpanan (sasaran / cadangan / untuk goals)
- [x] Wizard: pratonton bajet menyebut simpanan yang dicadangkan
- Keputusan reka bentuk: "pendapatan" bulanan untuk simpanan sebenar menggunakan **wang sebulan yang diagihkan** (bukan pendapatan mentah) supaya bulan PTPTN masuk sekali gus tidak dikira sebagai "disimpan"
- [x] Perubahan 03/12/2026 (permintaan pembangun): **bajet kategori automatik dibuang**. Bajet auto kini hanya mencipta had keseluruhan sebulan; bajet kategori auto bulan semasa dipadam oleh sync (bajet manual tidak disentuh); had kategori kini pilihan dan ditetapkan sendiri oleh pelajar; wizard tidak lagi mencipta had kategori. Sebab: kategori seperti Utilities/Travelling tidak digunakan semua pelajar dan had untuk setiap kategori menyesakkan tab Budget
- [x] 03/12/2026: pembangun melaporkan Fasa 5.2 + buang bajet kategori berjalan lancar di telefon
- [x] Pembaikan 03/12/2026 (laporan pembangun: edit allowance / tambah income tidak mengubah bahagian semester): Semester Overview kini menggunakan rekod allowance (diagihkan sepanjang semester) dan income tambahan; bajet auto & unjuran turut mengira income tambahan. Ujian: `test/fix_extra_income_test.dart`
- [x] 03/12/2026: `flutter analyze` — No issues found; `flutter test` — 138 ujian lulus (pada komputer pembangun)

## Fasa 5.3 — Semester plan: kos tetap & bil bulanan, kod siap (03/12/2026)
Sebab: permintaan pembangun — bahagian "Money for this semester" berulang dengan Allowance; kos tetap patut wajib; perlu medan bil (WiFi/internet, air & elektrik).
Diluluskan: bil sebulan; medan Internet/WiFi, Air & elektrik, Telefon/data, Kos lain; wizard diubah sama; migration 0008.
- [x] Migration `0008_semester_monthly_bills.sql`: `internet_monthly`, `utilities_monthly`, `phone_monthly`, `other_monthly` (≥ 0, lalai 0). Ujian SQL tempatan lulus: `supabase/tests/phase53_test_output_2026-12-03.txt`
- [x] Borang semester plan: bahagian wang dibuang untuk plan baharu (PTPTN/biasiswa direkod sebagai Allowance dengan sumber PTPTN); plan lama yang masih ada nilai wang memaparkan "From your earlier plan" supaya boleh dikosongkan; **Tuition** & **College/hostel/rental** wajib (0 dibenarkan); bahagian **Monthly bills**; Emergency savings dalam "More options"; pratonton guna kiraan yang sama dengan Semester Overview
- [x] Wizard langkah semester: tiada medan PTPTN; kos tetap wajib (0 dibenarkan); bil bulanan; petunjuk PTPTN di langkah allowance
- [x] Kiraan: bil × hari semester ÷ 30 ditolak dalam Semester Overview; bajet auto tolak bil sebulan; perbelanjaan kategori Internet & Data / Utilities tidak dikira lagi jika bil berkenaan dimasukkan (elak tolak dua kali)
- [x] Ujian: `test/phase53_bills_test.dart`
- [x] 03/12/2026: pembangun melaporkan semua berjalan lancar (migration 0008 dijalankan, ujian telefon)
- [x] 03/12/2026: `flutter analyze` — No issues found; `flutter test` — 138 ujian lulus (pada komputer pembangun)

## Fasa 6 — Integrasi, keselamatan & pengasingan data, kod siap (04/12/2026)
Diluluskan: A–D semua, migration 0009, Forgot password pilihan (i) Custom SMTP + kod OTP.
- [x] **A. Kemas kod:** buang `lib/widgets/common.dart` dan `lib/widgets/dashboard/quick_actions.dart` (sisa prototaip, tidak dipanggil). Audit: tiada lagi data palsu; satu-satunya "coming soon" (Privacy & security) kini dibina
- [x] **B. Skrin Privacy & security** (`privacy_security_screen.dart`): data yang disimpan, siapa boleh melihat (termasuk pembangun untuk penyelenggaraan), apa yang ada dalam telefon, penggunaan data; **tukar kata laluan** (sahkan kata laluan semasa dahulu); **padam akaun** (kata laluan + taip `DELETE`)
- [x] **C. Migration `0009_delete_my_account.sql`:** fungsi `delete_my_account()` (SECURITY DEFINER, `search_path` kosong, hanya `auth.uid()`; padam semua rekod → profil → `auth.users`). Service role key tidak digunakan dalam aplikasi. Aplikasi log keluar secara tempatan selepas itu (peringatan dibatalkan oleh `DashboardProvider.clear`)
- [x] **D. Ujian pengasingan menyeluruh** `supabase/tests/phase6_isolation_test.sql`: 12 jadual × baca/ubah/padam/cipta palsu oleh pelajar lain, anon, semua fungsi, padam akaun. Hasil: **80/80 PASS** (`phase6_isolation_test_output_2026-12-04.txt`). Ujian lama (rls, phase3–5.3) dijalankan semula dengan 0009: hasil sama (hanya bilangan kategori sistem 24→25 kerana Utilities dari 0003)
- [x] **Dua lubang pemilikan ditemui oleh ujian D dan dibaiki dalam 0009:** (1) allowance boleh dipautkan kepada semester plan pelajar lain; (2) bajet boleh menunjuk kepada kategori sendiri pelajar lain atau kategori income. Kini ditolak oleh trigger. Tiada data pelajar lain boleh dibaca melalui lubang ini
- [x] **E. Panduan `docs/FORGOT_PASSWORD_SETUP.md`:** Gmail + App Password (tanpa domain, disyorkan untuk FYP) atau Brevo (perlu domain); tetapan SMTP Supabase; templat Reset password dengan `{{ .Token }}`; ujian & penyelesaian masalah. Tiada perubahan kod (hint kod kini "Code from your email")
- [x] Ujian unit: `test/phase6_test.dart`
- [x] 04/12/2026: migration 0009 dijalankan di Supabase; dua fail lama dipadam oleh pembangun
- [x] 04/12/2026: `flutter analyze` — No issues found; `flutter test` — 146 ujian lulus (bersama Fasa 6.1)
- [x] 07/12/2026: ujian telefon lulus (tukar kata laluan, padam akaun ujian); `flutter analyze` bersih, 148 ujian lulus
- [ ] **Tugasan terakhir projek** (ditangguhkan atas permintaan 04/12/2026; dibuat paling akhir, selepas Fasa 7): sediakan custom SMTP + templat, kemudian uji Forgot password dengan akaun ujian

## Fasa 6.1 — Papan pemuka "Your plan" & carta hari/minggu, kod siap (04/12/2026)
Diluluskan: kad utama paling atas di Home; serlahkan Left to spend, belanja disyorkan sehari, Spendable for the semester, hari berbaki.
- [x] Kad baharu `widgets/dashboard/semester_plan_hero_card.dart` di bahagian paling atas Home (semasa semester belum tamat): "Day X of N", **Left to spend** (36pt, kotak hijau), **Spend per day** & **Days left** (24pt), **Spendable for the semester** (18pt), bar belanja, unjuran simpanan. Kad Semester Overview lama hanya untuk keadaan tiada plan / semester tamat
- [x] Skrin Semester: kad yang sama di atas; kad "Your plan" — fon lebih besar, Spendable tebal, Left to spend dalam kotak berwarna (merah jika terlebih belanja)
- [x] Kad "Spending" baharu (`widgets/semester_spending_card.dart`) menggantikan "Spending by week": pilihan **By day / By week**; semua minggu semester dipaparkan (minggu akan datang = 0); garis putus-putus = pelan; bar oren = melebihi pelan; nilai di atas bar (minggu); tekan bar untuk lihat jumlah; Highest / Average / Plan menggantikan label "Max"; petunjuk warna; boleh skrol mendatar dan dibuka pada minggu/hari semasa
- [x] Carta `widgets/period_bar_chart.dart` (tanpa pakej baharu); logik tulen `utils/spending_series.dart` + `dailyExpensesBetween` dalam `report_calculator.dart`
- [x] Ujian unit: `test/plan_dashboard_test.dart`
- [x] Pembaikan 04/12/2026: mesej "Expense … saved · Undo" tidak hilang (sejak Flutter 3.38, SnackBar yang ada butang tindakan tidak tutup sendiri). `showAppSnackBarOn` kini `persist: false`; tutup sendiri selepas 6 saat (ada Undo) atau 4 saat. Ujian widget: `test/snackbar_test.dart`. **Disahkan oleh pembangun 06/12/2026** (mesej kini hilang sendiri); `flutter test` — 148 ujian lulus
- [x] 04/12/2026: `flutter analyze` — No issues found; `flutter test` — 146 ujian lulus
- [x] 07/12/2026: ujian telefon lulus (kad utama, By day/By week, bar oren); `flutter analyze` bersih

## Fasa 7 — Persediaan UAT, SUS & dokumentasi, dokumen siap (07/12/2026)
Diluluskan: A–D semua; format Docs + Sheets; SUS dwibahasa; jawapan melalui Google Form.
- [x] **C. `docs/BUILD_APK.md`:** semakan `env.json` (publishable key sahaja), Confirm email dimatikan, projek percuma dijeda selepas 7 hari, bina `flutter build apk --release --dart-define-from-file=env.json`, nombor versi, tandatangan debug untuk UAT, arahan pasang untuk responden
- [x] **A. Doc "Pelan UAT MyBudget":** maklumat ujian, persediaan, skrip 12 tugasan (T1–T12), 36 kes ujian (UAT-01–36) berdasarkan kod Fasa 6.1, rekod isu, ringkasan keputusan, teks persetujuan responden. Semua ruang hasil kosong
- [x] **B. Doc "Borang SUS MyBudget":** teks Google Form, soalan nombor responden, 10 item SUS Inggeris (Brooke, 1996) + lajur BM untuk diisi daripada versi Melayu yang disahkan (SKAMA, Mohamad Marzuki et al., 2018, JMIR Hum Factors, CC BY 4.0), skala 1–5, langkah Google Form, cara skor & tafsiran, rujukan
- [x] **B. Sheet "Skor SUS MyBudget":** 40 baris responden (R01–R40), skor SUS automatik (ganjil − 1, 5 − genap, × 2.5; "Semak" jika jawapan di luar 1–5), gred Sauro & Lewis (2016), ringkasan (bilangan, purata, sisihan piawai, min, maks, % ≥ 68). Formula disemak dengan 1,000 kes rawak terhadap pengiraan standard. Tiada data responden dimasukkan
- [x] **D. Doc "Dokumentasi Sistem MyBudget (Bab 4)":** rajah seni bina, struktur kod (113 fail Dart), 12 modul, ERD (12 jadual, 8 kunci asing), kamus data dari migration 0001–0009, logik pengiraan, keselamatan (RLS, trigger, fungsi, 80/80), pengujian, had & kerja masa depan
- [x] **D. Doc "Panduan Pengguna MyBudget"** (Bahasa Melayu)
- [x] 07/12/2026: item BM SKAMA diisi oleh pembangun dalam borang SUS
- [x] **21/12/2026 — diselaraskan dengan Bab 1–3 laporan** (Objektif 5: SUS + UAT dengan soal selidik Likert 5 mata; Bab 3.6.3: pautan, 15–20 minit, Google Form; Bab 3.6.4: Bahagian A–E; Bab 3.7.1: SPSS):
  - Doc dinamakan semula **"Borang Soal Selidik Penilaian MyBudget"**: Persetujuan, A Demografi (6), B Reka bentuk antara muka (5), C Kebolehgunaan = 10 item SUS SKAMA, D Keberkesanan (5), E Kepuasan (4 + komen); skala Jadual 3.2; 32 soalan. Item B, D, E ditulis untuk kajian ini — perlu kesahan muka oleh penyelia/pakar dan Cronbach alpha
  - Soalan nombor responden dibuang (responden menguji sendiri melalui pautan); R01… diberi ikut susunan jawapan dalam Sheet
  - Pelan UAT: ujian kendiri tanpa pemerhati, 8 tugasan dalam mesej jemputan, 36 kes ujian fungsi oleh pembangun, ringkasan keputusan termasuk min B/D/E dan alpha
  - Dicadangkan kepada pembangun: seragamkan Objektif 4 ("terkawal") dengan Bab 3.6.3, dan sebut 10 item SUS dalam Bab 3.6.4
- [x] 21/12/2026: Google Form 6 bahagian dibina oleh pembangun menggunakan skrip Apps Script (`bina_borang_mybudget.gs`)
- [ ] Tindakan pembangun: semak item B/D/E dengan penyelia, bina APK, kongsi pautan
- [ ] Selepas UAT: isi Pelan UAT dan Sheet skor SUS dengan data sebenar; analisis untuk Bab 5

## Pelan seterusnya (21/12/2026, dipersetujui pembangun)
1. Ubah design → **tema D (gelap)**, berdasarkan Figma Community "Expensify – Budget Tracker App". Semua fungsi & kad kekal; rupa sahaja berubah
   - 🟡 **Peringkat 1 (21/12/2026; `flutter test` 152 lulus, disahkan pembangun; analyze & semakan telefon belum dilaporkan):** `AppColors` palet gelap (nama lama dikekalkan, dipetakan ikut makna + `surface`, `onPrimary`, `heroMuted`, warna gelang), `AppTheme` gelap (fon DM Sans + Syne), kad Your semester plan dengan 3 gelang (Semester passed / Budget used / Allowance used), navigasi bawah emas, FAB oren bulat, warna teks/latar disemak di semua fail. Fail fon mesti diletak dalam `assets/fonts/` (lihat README di situ). Ujian baharu `test/theme_d_test.dart`. Checkpoint Git: tag `before-theme-d`
   - 🟡 Butang back di Monthly Budget (21/12/2026): muncul bila tab Budget dibuka dari pintasan (Profile → Monthly budget, kad bajet di Home); butang back Android ikut sama. Dibuka dari bar bawah = tiada butang (tiada tempat untuk kembali)
   - ⬜ Peringkat 2: semak setiap skrin lain (Transactions, Budget, Reports, Profile, borang, Setup, Learn, carta, dialog)
   - 🟡 **Nama baharu PocketFlow + logo 2 (21/12/2026, belum disahkan):** semua teks "MyBudget" dalam app, nama di telefon (`android:label`), konfigurasi VS Code dan docs ditukar kepada PocketFlow. Logo "P emas-oren + aliran teal" dilukis dalam kod (`lib/widgets/pocketflow_logo.dart`) untuk Welcome & Login; ikon app Android (PNG 5 saiz + adaptive icon Android 8+) dalam `android/app/src/main/res`. ID pakej `com.example.mybudget_flutter` & nama folder **tidak** ditukar. Ujian baharu `test/pocketflow_logo_test.dart`. Checkpoint: tag `before-pocketflow`. Nota: ada app iOS lain bernama "PocketFlow – Income & Expenses"; OK untuk FYP, kaji semula jika mahu terbit
   - 🟡 **Home diringkaskan (21/12/2026, permintaan pembangun, belum disahkan):** Home kini hanya ada kad semester (atau kad "cipta pelan" jika tiada pelan aktif), Recent transactions dan Learn. Dibuang dari Home: Student Allowance Tracker, butang pintas (shortcut), Monthly budget, ringkasan bulan, Spending Insights, Savings goals. Semua masih boleh dicapai: Allowance & Savings goals (Profile), Budget (tab), ringkasan bulan (Reports), Insights (butang "Insights" pada kad Spending by category di Reports, baharu), Survival detail (Profile → Allowance). Dikekalkan bersyarat: kad Setup (pengguna baharu) dan amaran Survival mode (bila duit hampir habis). Fail kad lama tidak dipadam (mudah dipulihkan). Checkpoint: tag `before-home-simple`
2. Dwibahasa Inggeris + Melayu. Keputusan pembangun 21/12/2026: kamus Dart sendiri (`lib/l10n/`), bahasa disimpan dalam telefon (`shared_preferences`), artikel Learn kekal BM, kali pertama ikut bahasa telefon. 4 peringkat:
   - 🟡 **P1 (21/12/2026, belum disahkan):** `S` + `LanguageProvider` + `flutter_localizations`, Profil → Language dan butang EN/BM di Welcome, nama bulan BM (`AppDates.malay`), navigasi bawah, Welcome, Login, Register, Home + kad semester/terkini/Learn/Survival, dialog & medan umum. Ujian `test/language_test.dart`. Checkpoint: tag `before-bilingual`
   - 🟡 **P2 (22/12/2026, belum disahkan):** nama kategori asal ikut bahasa (`lib/l10n/category_names.dart`, ikut kunci kategori; tajuk transaksi yang sama dengan nama kategori pun diterjemah; kategori ciptaan pelajar kekal), Transactions, Quick Add, borang transaksi, Budget + borang bajet, Monthly savings (kad + borang sasaran), Reports, carta bar
   - 🟡 **P3 (22/12/2026, belum disahkan):** Profile, edit profil, set semula data, tetapan & senarai notifikasi, transaksi berulang, kategori saya, elaun (borang, butiran, kad penjejak), matlamat simpanan (senarai, borang, butiran, tambah simpanan), kalkulator kongsi belanja, Survival Mode, Spending Insights, privasi & keselamatan, pelan semester (borang, butiran, kad belanja harian/mingguan), wizard Setup, menu Learn/artikel/kuiz (isi artikel kekal BM), skrin lupa kata laluan
   - 🟡 **P4 (22/12/2026, belum disahkan):** mesej ralat, semakan borang, notifikasi dalam app & telefon (dijana dalam bahasa semasa; yang lama kekal), cadangan Learn, sumber kewangan, templat simpanan, kumpulan belanja, jenis kongsi belanja, ayat insight. Tidak diterjemah: nama saluran notifikasi Android, kad Home lama yang tidak digunakan lagi, kata kunci carian kategori (sudah BM+EN)
2b. ❌ **Gambar profil: dibatalkan oleh pembangun (22/12/2026).** Kod dan migration 0010 dibuang (dikembalikan ke tag `before-avatar`). Jika migration 0010 sudah dijalankan di Supabase, lajur `avatar_path` dan bucket `avatars` tidak mengganggu app
   - ✅ **Semakan kod 23/12/2026 (disahkan pembangun):** `flutter analyze` → No issues found!; `flutter test` → 161 lulus (meliputi tema D, PocketFlow, Home ringkas, dwibahasa P1–P4, pembaikan lupa kata laluan). Baris `[PocketFlow] Database error …` semasa ujian adalah dijangka (ujian sengaja memberi ralat palsu). Semakan di telefon (EN + BM) belum dilaporkan
   - 🟡 24/12/2026: pautan pengesahan e-mel membuka `localhost` (Site URL lalai). Tiada perubahan kod: halaman statik "E-mel anda telah disahkan" (BM + EN) dihoskan di Netlify (`astounding-sprinkles-267f55.netlify.app`, dijadikan Public) dan akan dijadikan Site URL di Supabase → Authentication → URL Configuration. E-mel dari Gmail projek kadang-kadang masuk Spam: mesej jemputan UAT perlu minta responden semak Spam dan tekan "Bukan spam". Ujian daftar akaun baharu belum dilaporkan
   - 📝 **Cadangan Bab 5 (kajian lanjutan), dipersetujui pembangun 24/12/2026, tidak dibina:** simpanan automatik separa (cadangan tambah baki had harian ke matlamat, pengguna sahkan); versi iOS (Flutter + Supabase sama); baris "Belum diagihkan" di skrin Bajet; e-mel daripada domain sendiri supaya tidak masuk Spam; kod OTP untuk pengesahan pendaftaran
3. UAT dengan responden
4. Forgot password (paling akhir)
   - ✅ 22/12/2026: pembangun sediakan Gmail projek + App Password, Custom SMTP Supabase (smtp.gmail.com:587) dan templat "Reset password" dengan `{{ .Token }}` (EN + BM). E-mel kod **berjaya sampai** (disahkan pembangun)
   - 🟡 Pembaikan 22/12/2026 (belum disahkan): selepas tukar kata laluan, app tidak lagi terus masuk. `AuthService.resetPasswordWithCode` log keluar (semua peranti) selepas simpan kata laluan; `AuthGate` abaikan sesi sementara semasa set semula; skrin kembali ke Log masuk dengan mesej "Log masuk dengan kata laluan baharu". Checkpoint: tag `before-forgot-fix`
- Ciri AI: **tidak dibuat** (keputusan pembangun 21/12/2026)

## Masih data palsu (akan diganti)
- Tiada. Disemak dalam Fasa 6 (04/12/2026).

## Keputusan teknikal penting
| Keputusan | Sebab |
|---|---|
| Provider untuk state management | Ringan, mudah difahami untuk FYP |
| Kunci Supabase melalui `--dart-define-from-file=env.json` | Tiada kunci dalam kod / GitHub, tiada pakej tambahan |
| Profil dicipta oleh trigger DB (`handle_new_user`) | Berfungsi walaupun pengesahan email dihidupkan (tiada sesi semasa daftar) |
| Reset kata laluan guna kod OTP, bukan pautan | Tiada konfigurasi deep link Android |
| Wang `numeric(12,2)` dalam DB | Tepat, tiada ralat pembundaran float |
| Kandungan literasi kewangan disimpan dalam aplikasi; hanya keputusan kuiz dalam DB | Kurang kerumitan; kandungan statik |
| Kategori sistem (`user_id NULL`) + kategori pengguna | Kategori pelajar standard, boleh ditambah sendiri |
| `notifications.dedupe_key` unik | Elak notifikasi berganda |
| `transactions.shared_expense_id` unik | Elak rekod perbelanjaan berganda dari kalkulator kongsi |
| `allowance_periods.income_transaction_id` | Elak elaun dikira dua kali (rekod elaun + transaksi pendapatan) |
| Satu semester aktif sahaja bagi setiap pelajar (indeks unik separa) | Pengiraan semester yang jelas |
| Hanya lajur akademik boleh dikemas kini dalam `profiles` (column grant) | Email/id tidak boleh diubah dari aplikasi |

## Peraturan perniagaan (dilaksanakan dalam `lib/utils/finance_calculator.dart`)
- Wang dikira dalam **sen (int)**; pembahagian dibundarkan ke bawah (tidak pernah terlebih cadang).
- **Elaun:** boleh belanja = elaun − komitmen − simpanan dirizab; pendapatan lain = income dalam tempoh elaun
  (kecuali transaksi yang dipautkan kepada elaun); belanja = expense dari tarikh terima hingga hari ini;
  baki = boleh belanja + pendapatan lain − belanja; % guna = belanja ÷ (boleh belanja + pendapatan lain);
  had harian dirancang (asas Survival Mode) kekal berdasarkan elaun sahaja; had harian = baki ÷ hari ke elaun seterusnya; jika tarikh elaun seterusnya sudah lepas → 0 hari, minta rekod elaun baharu.
- **Elaun vs pendapatan:** rekod elaun boleh dipautkan ke satu transaksi pendapatan (`income_transaction_id`) — tracker guna rekod elaun, laporan guna transaksi; tiada kiraan berganda.
- **Survival Mode:** guna elaun aktif jika ada, jika tidak guna pelan semester yang sedang berjalan.
  Nisbah = had harian semasa ÷ had harian dirancang. Critical: baki ≤ 0; Survival: < 50%; Caution: < 85%; Healthy: selainnya.
- **Insights:** hanya jika ≥ 3 expense bulan ini; perbandingan bulan lepas hanya jika bulan lepas juga ≥ 3 expense.
- **Kumpulan kategori:** Food, Transport, Academic, College & Living, Entertainment, Others (`lib/constants/spending_groups.dart`).

## Peraturan perniagaan Fasa 3
- **Tahap bajet:** ok < 80%; near 80–99%; reached = 100% tepat; exceeded > 100%. Bajet keseluruhan kira semua perbelanjaan bulan itu; bajet kategori kira kategori itu sahaja.
- **Amaran:** satu kunci unik bagi setiap amaran (cth. `budget_80:2026-11:overall`); hanya tahap tertinggi bagi setiap bajet; DB abaikan kunci sedia ada.
- **Berulang bulanan:** kekalkan hari bulan tarikh mula (31 → hari terakhir bulan pendek, kemudian kembali ke 31). Mingguan: +7 hari.
- **Sambung semula selepas jeda:** tarikh yang terlepas semasa jeda dilangkau (tidak direkod).
- **Corak:** hanya perbelanjaan manual (bukan dijana); diabaikan jika sudah ada rekod berulang aktif bagi kategori & jumlah serupa; cadangan bermula bulan depan pada hari yang sama.

## Peraturan perniagaan Fasa 4
- **Kongsi belanja:** bahagian asas = jumlah sen ÷ peserta (dibundar ke bawah); baki sen dibayar 1 sen lebih oleh beberapa orang supaya jumlah tepat. Bahagian sendiri = bahagian asas. Minimum 1 sen seorang.
- **Unjuran:** purata harian = belanja ÷ hari berlalu (termasuk hari ini); unjuran = purata × hari berbaki; wang habis jika unjuran > baki; tarikh habis = hari ini + (baki ÷ purata) hari.
- **Cadangan potong:** tampung kekurangan daripada kategori bukan keperluan, terbesar dahulu, tidak melebihi jumlah yang telah dibelanjakan.
- **Notifikasi:** zon masa Asia/Kuala_Lumpur; jadual "inexact" (boleh lewat beberapa minit); jadual disusun semula pada setiap refresh (cancelAll + jadual semula, maks 40); amaran baharu sahaja dipaparkan (dikembalikan oleh upsert).
- **Kebenaran:** jika pelajar pilih "Not now" atau Android menolak, tetapan dimatikan supaya tidak ditanya berulang kali.

## Peraturan perniagaan Fasa 4.5
- **Cadangan bajet (wizard):** Food 40% (Campus Food 30, Groceries 10), Transport 15% (Transportation 12, Travel Home 3), College & Living 15% (Internet 5, Personal Care 5, Utilities 5), Academic 10% (Books 5, Printing 5), Entertainment 10%, Others 10% (penimbal, tiada bajet kategori). Dibundar ke bawah ke RM penuh. Bajet keseluruhan = wang belanja sebulan. **Cadangan permulaan berasaskan peraturan, bukan hasil kajian.**
- **Wang belanja sebulan:** (elaun − komitmen − simpanan) ÷ bilangan bulan tempoh; atau × 30 ÷ hari jika bukan bulan penuh; atau daripada pelan semester.
- **Auto-renew:** tempoh baharu bermula pada tarikh elaun seterusnya; panjang sama (bulan penuh atau bilangan hari).
- **Butang pintas:** ≥ 3 rekod manual sama (penerangan tanpa beza huruf besar/kecil + jumlah + kategori) dalam 30 hari; maks 4.
- **Simpanan mingguan diperlukan:** baki sasaran ÷ minggu berbaki hingga tarikh sasaran (minggu dan sen dibundar ke atas). Tiada tarikh sasaran atau tarikh sudah lepas → tidak dipaparkan.
- **Sasaran selesai:** ditanda automatik apabila jumlah disimpan ≥ sasaran; dibuka semula jika sumbangan dipadam dan jumlah jatuh di bawah sasaran.
- **Purata harian (Reports):** jumlah perbelanjaan bulan ÷ hari yang sudah berlalu dalam bulan itu (bulan lepas = semua hari).

## Peraturan perniagaan Fasa 5.1 (bajet automatik)
- **Wang sebulan** = allowance semasa (selepas komitmen & simpanan dikhaskan, per bulan) + semester plan yang belum tamat (PTPTN/biasiswa − yuran − asrama − komitmen lain − simpanan kecemasan, × 30 ÷ hari semester). Allowance dalam semester plan hanya dikira jika tiada rekod allowance (elak kira dua kali). Jika jumlah negatif → 0.
- **Simpanan sasaran**: setiap sasaran aktif dengan tarikh akan datang → baki ÷ bulan berbaki (hari ÷ 30, dibundar ke atas; minimum 1), dibundar ke atas ke sen. Jumlah ditolak dihadkan kepada separuh wang sebulan (amaran dipaparkan).
- **Bajet keseluruhan** = wang − simpanan sasaran, dibundar ke bawah ke RM penuh.
- ~~Bajet kategori automatik (peratus tetap + corak sebenar)~~ — **dibuang 03/12/2026**: hanya had keseluruhan yang automatik; had kategori pilihan (manual).
- Hanya bulan semasa diurus automatik. Bajet manual tidak disentuh; bajet auto selain had keseluruhan dipadam. Bajet auto tidak boleh dipadam semasa auto hidup (ia akan dicipta semula).
- **Peraturan berasaskan peraturan untuk FYP, bukan hasil kajian.**

## Peraturan perniagaan Fasa 5.3 (bil bulanan)
- Bil semester = (internet + air/elektrik + telefon + lain-lain) sebulan × hari semester ÷ 30; termasuk dalam "Fixed costs" Semester Overview.
- Bajet auto: semester sebulan = (dana plan lama − kos tetap semester) × 30 ÷ hari − bil sebulan.
- Perbelanjaan kategori `internet_data` dikecualikan jika bil internet atau telefon > 0; `utilities` jika bil air/elektrik > 0 (di samping yuran & asrama).
- Income PTPTN/Scholarship dikecualikan sebagai income tambahan hanya bagi plan lama yang masih ada wang sendiri; plan baharu mengambil PTPTN daripada rekod Allowance (rekod income Allowance Tracker dikecualikan melalui id).

## Peraturan perniagaan: income tambahan & semester (pembaikan 03/12/2026)
- **Income tambahan** = rekod pendapatan selain (a) yang dicipta oleh Allowance Tracker (dikenal pasti melalui `income_transaction_id` 24 elaun terakhir), (b) kategori PTPTN dan Scholarship (dirancang dalam semester plan), (c) Family Allowance jika semester plan ada "Semester allowance" dan tiada rekod allowance.
- **Semester Overview**: dana = allowance (jika ada rekod allowance: wang sebulan allowance × hari semester ÷ 30; jika tiada: allowance dalam plan) + PTPTN/biasiswa + income tambahan dalam semester setakat hari ini. Spendable = dana − yuran − asrama − komitmen lain − simpanan kecemasan.
- **Bajet auto**: wang bulan ini = allowance sebulan + semester sebulan + income tambahan **bulan ini**.
- **Unjuran**: simpanan sebenar bulan lepas = wang sebulan (tanpa income tambahan bulan ini) + income tambahan bulan itu − perbelanjaan bulan itu.

## Peraturan perniagaan Fasa 5.2 (sasaran simpanan)
- **Cadangan** = 10% wang sebulan (dibundar ke bawah ke RM10), tidak melebihi had munasabah.
- **Had munasabah** = wang sebulan − keperluan (dibundar ke bawah ke RM10). Keperluan = 80% wang sebulan (makan, pengangkutan, kehidupan, akademik dalam pembahagian permulaan) sehingga ada sebulan penuh rekod; kemudian purata belanja kategori keperluan sebenar (maks 2 bulan penuh, ≥ 5 perbelanjaan, tanpa yuran/asrama).
- **Diasingkan sebulan** = max(sasaran, simpanan goals [dihadkan separuh wang]), tidak melebihi wang sebulan. Sasaran tidak munasabah tetap dihormati dengan amaran.
- **Unjuran hujung semester** (perlu semester plan yang belum tamat): simpanan sebenar bulan lepas dalam semester + diasingkan sebulan × bulan berbaki (termasuk bulan ini). Simpanan sebenar sebulan = wang sebulan − perbelanjaan direkod bulan itu (tanpa yuran/asrama). "On track" jika jumlah sebenar ≥ sasaran × bilangan bulan lepas.
- Peraturan berasaskan heuristik untuk FYP (selari dengan panduan 50/30/20 dalam Learn), bukan hasil kajian.

## Peraturan perniagaan Fasa 5 (Learn)
- Topik lengkap apabila skor terbaik ≥ 60% (cth 3/5). Setiap cubaan disimpan; yang terbaik dipaparkan.
- "Tip untuk anda" (ikut keutamaan, topik yang sudah lengkap dilangkau): Survival Mode aktif → Dana Kecemasan; elaun semasa daripada PTPTN → Urus Wang PTPTN; makan ≥ 40% perbelanjaan bulan ini → Jimat di Kampus; tiada bajet bulan ini → Asas Bajet; tiada sasaran simpanan → Menyimpan untuk Sasaran; selain itu → topik pertama yang belum lengkap.

## Peraturan perniagaan Fasa 4.6
- Padam elaun: hanya rekod pendapatan yang dipautkan kepada elaun itu (`income_transaction_id`) boleh dipadam bersama; perbelanjaan tidak pernah dipadam.
- Jika tiada lagi elaun dengan tarikh terima sama atau lebih baharu selepas dipadam, `auto_renew` dimatikan pada elaun yang tinggal.
- Reset: semua rekod milik pelajar dipadam termasuk keputusan kuiz dan kategori sendiri; kategori sistem, akaun, profil dan tetapan notifikasi kekal.

## Peraturan perniagaan semester
- Dana semester = elaun semester + PTPTN/biasiswa.
- Dana boleh belanja = dana semester − yuran pengajian − yuran penginapan − komitmen lain − simpanan kecemasan.
- Bajet harian disyorkan = baki boleh belanja ÷ hari berbaki (minimum 1 hari; jika baki ≤ 0 → amaran Survival Mode).
- Perbelanjaan kategori Tuition Fees / Hostel Fees yang sudah dikira sebagai komitmen tidak ditolak dua kali.

## Peraturan perniagaan Fasa 6.1 (carta belanja semester)
- Pelan sehari = Spendable for the semester ÷ bilangan hari semester (`plannedDailyCents`); pelan seminggu = × 7. Garis pelan ialah nilai asal ini, manakala "Spend per day" pada kad utama ialah baki ÷ hari berbaki (`dailyLimitCents`)
- Minggu bermula pada tarikh mula semester (W1 = hari 1–7), bukan hari Isnin
- Yuran pengajian, asrama dan bil bulanan yang dimasukkan tidak dikira (kos tetap)
- Highest / Average / bilangan melebihi pelan hanya mengira hari/minggu sehingga hari ini

## Isu diketahui
- **iPhone:** tidak dibina/diuji (perlu Mac + Xcode). Notifikasi sistem untuk Android sahaja.
- **Push dari server (FCM):** tidak dilaksanakan; amaran bajet dikira apabila aplikasi dibuka. Cadangan future work.
- **Forgot password:** Custom SMTP Gmail dan templat kod disediakan, dan e-mel kod berjaya sampai (22/12/2026). Pembaikan aliran selepas tukar kata laluan lulus ujian automatik, tetapi semakan penuh di telefon belum direkod. Panduan: `docs/FORGOT_PASSWORD_SETUP.md`.
- Perkhidmatan email lalai Supabase hanya menghantar kepada ahli pasukan projek. Untuk UAT: matikan
  "Confirm email" atau sediakan Custom SMTP. Lihat `docs/SUPABASE_SETUP.md`.
- `flutter_lints` masih ^3.0.0 (tidak dinaik taraf untuk elak perubahan tidak perlu).

## 24/12/2026 — Perubahan selepas semakan telefon

| Perubahan | Status |
| --- | --- |
| Quick Add: butang "Borang penuh" tidak terkeluar skrin (BM) | 🟡 analyze/test lulus 31/12/2026; semakan telefon belum direkod |
| Logo baharu (P emas + gelombang teal), ikon Android dilukis semula | Diganti oleh logo SemSaver (30/12/2026) |
| Skrin Semester: kad "Your plan" dibuang | 🟡 |
| Bajet bulanan: bayaran yuran/kolej/bil pelan semester tidak dikira dua kali; label "Yuran & bil semester (dibahagi ikut bulan)" | 🟡 |
| Avatar profil: 6 baka kucing (Calico, Siam, Tabby, Oyen, British Shorthair, Maine Coon), migration 0010 `avatar_key` | 🟡 perlu jalankan 0010 dalam Supabase |

## 25/12/2026 — Reka bentuk gaya A (warna asal kekal)

Susun atur gaya A (Material 3, "gelang besar") diluluskan oleh pembangun, dengan tema gelap, emas/teal dan fon DM Sans/Syne yang asal. Fungsi tidak berubah. Tag sandaran: `before-gaya-a`.

| Fasa | Perubahan | Status |
| --- | --- | --- |
| A1 | Bar navigasi Material 3 (`NavigationBar`, pil emas di belakang tab aktif) | 🟡 analyze/test lulus 31/12/2026; semakan telefon belum direkod |
| A1 | Home: `SemesterRingHero` — gelang besar baki semester, cip had belanja dengan butang Hari/Minggu/Bulan, 3 gelang kecil | 🟡 |
| A1 | Home: senarai "Transaksi terkini" rata (tiada kad), ikon transaksi bulat | 🟡 |
| A1 | Home: butang "Tambah" panjang berwarna emas (menu sama) | 🟡 |
| A2 | Transactions: tajuk besar, bar carian bulat, cip penapis Material 3 (emas bila dipilih), senarai rata ikut tarikh, butang "Tambah" emas | 🟡 |
| A2 | Budget: bajet keseluruhan jadi gelang besar (baki di tengah, peratus), ikon kategori bulat | 🟡 |
| A2 | Reports: ringkasan jadi 3 petak rata (Pendapatan, Perbelanjaan, Baki), carta donut lebih besar | 🟡 |
| A3 | Profile: avatar besar di tengah, menu rata berikon bulat. Semester: gelang besar sama seperti Home (pecahan pelan kekal). Survival: gelang baki wang + cip status + 2 petak. Savings & butiran matlamat: gelang kemajuan. Learn: gelang topik selesai, senarai rata. Quiz: bar kemajuan emas, markah dalam gelang. Komponen kongsi: `lib/widgets/design_a.dart` | 🟡 ujian automatik lulus (`test/design_a3_test.dart`, 19 ujian); belum disemak di telefon |
| A4 | Welcome diringkaskan: logo besar di tengah, nama PocketFlow, satu ayat pendek, 3 cip pendek (Pelan semester, Had harian, Tip kewangan), dua butang sama | 🟡 (`test/welcome_simple_test.dart`, 2 ujian) |
| A4 | Login, Wizard | ⏳ |

Nota: had sebulan = had sehari × 30 (`SemesterSummary.monthlyLimitCents`). Ujian baharu: `test/design_a_test.dart` (4 ujian). Sejak A3, kad `SemesterPlanHeroCard` tidak lagi dipaparkan; hanya fungsi `dayProgressText` masih digunakan.

## 25/12/2026 — Reka bentuk halus (C1–C3)

Rupa asal PocketFlow dikekalkan dan dihaluskan mengikut mockup 62 paparan yang diluluskan pembangun. Fungsi dan pengiraan tidak berubah. Titik undur: commit `62c453a`.

| Fasa | Perubahan | Status |
| --- | --- | --- |
| C1 | Warna latar, kad dan bar bawah lebih gelap (`app_colors.dart`); 6 saiz teks (`AppText`), baru dipakai pada Home dan komponen kongsi | 🟡 |
| C1 | Butang: utama emas, tidak aktif kelabu, sedang menyimpan emas malap, kedua bergaris | 🟡 |
| C1 | Logo "Mengintai" (makhluk kecil keluar dari poket, gelap atas emas; menggantikan logo A pada hari yang sama) dan ikon Android. Ikon dijana daripada logo: `flutter test tool/generate_app_icons.dart`. Skrin pembukaan Android gelap, bukan putih | 🟡 Logo diganti oleh logo SemSaver (30/12/2026) |
| C1 | Home: gelang berganda (wang tinggal + masa tinggal), satu panel "Boleh belanja" Hari/Minggu/Bulan, amaran dengan butang "Lihat butiran", kad persediaan dengan logo. Skrin Semester guna gelang yang sama | 🟡 |
| C2 | Budget: kad baki dengan bar dan garis "hari ini" (menggantikan gelang), bajet kategori jadi senarai rata, bajet automatik menunjukkan pecahan belanja/simpan dengan "Cara pengiraan" yang boleh dibuka, kad simpanan bulanan dengan bar dan cip bulan. Komponen: `lib/widgets/budget_cards.dart`; ujian: `test/design_c2_budget_test.dart` | 🟡 |
| C2 | Transactions, Reports, Insights, Savings, Semester, Survival: kad dan bar menggantikan donut dan gelang (gelang Semester kekal), penapis berbentuk pil, suis Ikut hari / Ikut minggu, susunan Semester ikut mockup. Pengiraan tidak berubah. Borang dan helaian masukan ditangguh ke C3. Komponen kongsi: `lib/widgets/design_a.dart`; ujian: `test/design_c2_screens_test.dart`. Analyze bersih, 264 ujian lulus; belum disemak pada telefon | 🟡 |
| C3 | Welcome, Login, Daftar, Wizard, Learn, Quiz, Profile dan semua borang, helaian bawah serta dialog: gaya medan, butang, suis dan pil yang sama di semua skrin. Gelang di Learn dan Quiz diganti bar. Pengiraan, pengesahan dan simpanan data tidak berubah. Komponen kongsi baharu: `lib/widgets/form_layout.dart`; ujian: `test/design_c3_test.dart`. Analyze bersih, 359 ujian lulus; dicuba oleh pembangun pada telefon | 🟡 |
| Tambahan | Laporan: "Baki" jadi "Pendapatan tolak belanja" dengan nota; Budget: tanda soal "Perbelanjaan tanpa bajet" membuka penerangan (BM + EN) | 🟡 |
| Tambahan | **Gambar profil sendiri** (25/12/2026, diminta semula oleh pembangun selepas dibatalkan 22/12): galeri → dipotong segi empat 384 px, bucket peribadi `profile-photos`, `photo_path`; kucing dan huruf nama kekal. Gambar dipadam sebelum akaun dipadam. Pakej baharu `image_picker`. Ujian: `test/profile_photo_test.dart`. Ujian SQL `supabase/tests/profile_photo_test.sql` ditulis tetapi **belum dijalankan** | 🟡 0011 dijalankan, muat naik dicuba di telefon oleh pembangun; pengasingan antara dua akaun belum diuji |

- Gelang wang: merah jika terlebih belanja, oren jika peraturan amaran sedia ada (`assessSurvival`) aktif untuk pelan semester, selain itu emas.
- Dibuang dari Home (ikut mockup): 3 gelang kecil, nama/tarikh/edit pelan (ada di skrin Semester), cip universiti dan semester (ada di Profile), kemajuan topik Learn (ada di Learn).
- Ujian: `test/design_c1_test.dart`. Belum disemak di telefon.
- Pembetulan ujian: `design_a3_test.dart` kini memuatkan bahasa sebelum skrin dibina, supaya ujian BM benar-benar dalam BM.

## Kredit "Powered by META" (30/12/2026)
- Diminta oleh pembangun: kredit dan logo Fakulti Komputeran dan Meta-Teknologi di bawah setiap skrin.
- Satu komponen sahaja: `lib/widgets/meta_credit.dart`, dipasang melalui `MaterialApp.builder` dalam `lib/main.dart`. Logo: `assets/images/meta_logo.png`. Kredit disembunyikan semasa papan kekunci terbuka.
- Ujian: `test/meta_credit_test.dart` (4 ujian), lulus 31/12/2026. Semakan pada telefon belum direkod.

## 30/12/2026: Nama baharu SemSaver dan logo baharu

- Nama app ditukar daripada PocketFlow kepada SemSaver (nama pakej dan applicationId dikekalkan).
- Logo baharu (topi graduasi, syiling dan dompet) dan ikon Android.
- Logo dilukis dalam kod: `lib/widgets/semsaver_logo.dart`; ujian: `test/semsaver_logo_test.dart`.
- 31/12/2026: `flutter analyze` tiada isu, `flutter test` 375 lulus. Semakan pada telefon belum direkod.
