# Peta Kod untuk Viva: SemSaver

Gunakan dokumen ini apabila panel bertanya "kod untuk ini di mana?".

**Cara buka dengan pantas di VS Code:** tekan `Ctrl + P`, tampal lokasi seperti `lib/utils/auto_budget.dart:190`, kemudian tekan Enter. VS Code terus pergi ke baris itu.

Nombor baris disemak pada 28/12/2026. Jika kod berubah, nombor boleh beralih. Cari nama fungsi dengan `Ctrl + Shift + F`.

**Kandungan**
1. Lima lokasi yang wajib diingat
2. Susunan folder
3. Pengiraan kewangan
4. Warna, fon dan reka bentuk
5. Apa jadi apabila pengguna menyimpan transaksi
6. Log masuk dan keselamatan
7. Pangkalan data
8. Ciri lain
9. Ujian
10. Jika panel minta ubah sesuatu secara langsung

---

## 1. Lima lokasi yang wajib diingat

| Jika panel tanya | Fungsi | Lokasi |
|---|---|---|
| Kiraan bajet | `calculateAutoBudget` | `lib/utils/auto_budget.dart:190` |
| Kiraan had harian semester | `calculateSemester` | `lib/utils/finance_calculator.dart:256` |
| Survival Mode | `assessSurvival` | `lib/utils/finance_calculator.dart:366` |
| Warna aplikasi | `class AppColors` | `lib/theme/app_colors.dart:19` |
| Keselamatan data (RLS) | `foreach t in array` | `supabase/migrations/0001_initial_schema.sql:407` |

---

## 2. Susunan folder

| Folder | Kegunaan | Ayat untuk panel |
|---|---|---|
| `lib/screens/` | Paparan | "Apa yang pengguna nampak." |
| `lib/widgets/` | Komponen guna semula | "Butang, kad, gelang dan carta." |
| `lib/providers/` | Keadaan aplikasi | "Penghubung antara skrin dan data." |
| `lib/utils/` | Pengiraan dan peraturan | "Semua formula, diasingkan supaya mudah diuji." |
| `lib/repositories/` | Capaian jadual Supabase | "Satu fail untuk setiap modul data." |
| `lib/services/` | Log masuk dan notifikasi | "Perkhidmatan luar." |
| `lib/models/` | Bentuk data | "Menukar data jadual kepada objek Dart." |
| `lib/theme/` | Warna, fon, tema | "Satu tempat untuk seluruh reka bentuk." |
| `lib/l10n/` | Teks BM dan Inggeris | "Kamus dua bahasa." |
| `lib/content/` | Artikel dan kuiz | "Kandungan Learn." |
| `supabase/migrations/` | Struktur pangkalan data | "11 fail SQL bernombor." |

---

## 3. Pengiraan kewangan

Semua wang dikira dalam **sen**. Dalam kod, `Cents` pada hujung nama bermaksud sen. Simbol `~/` bermaksud bahagi dan buang perpuluhan.

### 3.1 Bajet automatik

| Bahagian | Fungsi | Lokasi |
|---|---|---|
| Fungsi utama | `calculateAutoBudget` | `lib/utils/auto_budget.dart:190` |
| Wang sebulan | `final money` | `lib/utils/auto_budget.dart:214` |
| Bajet akhir | `final spendable` | `lib/utils/auto_budget.dart:235` |
| Peratus cadangan simpanan | `suggestedSavingsPercent` | `lib/utils/auto_budget.dart:47` |
| Had simpanan munasabah | `savingsAdvice` | `lib/utils/auto_budget.dart:70` |
| Simpanan untuk matlamat | `monthlyGoalSavingCents` | `lib/utils/auto_budget.dart:176` |
| Elaun ditukar kepada sebulan | `monthlySpendableCents` | `lib/utils/allowance_renewal.dart:55` |
| Wang semester sebulan | `semesterMonthlyCents` | `lib/utils/auto_budget.dart:168` |
| Tempat fungsi dipanggil | `calculateAutoBudget` | `lib/providers/dashboard_provider.dart:263` |
| Simpan bajet ke pangkalan data | `_syncAutoBudgets` | `lib/providers/dashboard_provider.dart:417` |

Baris paling penting:

```dart
final money = base + extraIncome;
final target = savingsTargetCents ?? advice.suggestedCents;
var setAside = target > goalsPart ? target : goalsPart;
if (setAside > money) setAside = money;
final spendable = (money - setAside) ~/ 100 * 100;
```

**Maksud setiap baris:**
1. Wang bulan ini = wang asas + pendapatan tambahan.
2. Guna sasaran simpanan pelajar. Jika tiada, guna cadangan aplikasi.
3. Pilih yang lebih besar antara sasaran bulanan dengan keperluan matlamat.
4. Simpanan tidak boleh melebihi wang yang ada.
5. Bajet = wang − simpanan, dibundarkan ke bawah kepada ringgit penuh.

**Contoh:** wang RM 900, simpanan 10% = RM 90. Bajet = **RM 810**.

### 3.2 Had harian

| Bahagian | Fungsi | Lokasi |
|---|---|---|
| Kiraan semester | `calculateSemester` | `lib/utils/finance_calculator.dart:256` |
| Had harian semester | `final dailyLimit` | `lib/utils/finance_calculator.dart:305` |
| Had seminggu (× 7) | `weeklyLimitCents` | `lib/utils/finance_calculator.dart:195` |
| Had sebulan (× 30) | `monthlyLimitCents` | `lib/utils/finance_calculator.dart:198` |
| Kiraan elaun | `calculateAllowance` | `lib/utils/finance_calculator.dart:74` |
| Had harian elaun | `final dailyLimit` | `lib/utils/finance_calculator.dart:109` |

```dart
final available = spendable + extraIncome;
final remaining = available - spent;
final dailyLimit = remaining > 0 ? Money.divide(remaining, divisor) : 0;
```

**Maksud:** kira wang yang ada, tolak belanja, kemudian bahagi dengan hari yang tinggal. Jika wang sudah habis, hadnya sifar.

### 3.3 Survival Mode

| Bahagian | Fungsi | Lokasi |
|---|---|---|
| Tentukan tahap | `assessSurvival` | `lib/utils/finance_calculator.dart:366` |
| Had 85% | `cautionRatio` | `lib/utils/finance_calculator.dart:358` |
| Had 50% | `survivalRatio` | `lib/utils/finance_calculator.dart:359` |
| Ramalan tarikh wang habis | `projectSpending` | `lib/utils/projection.dart:44` |
| Cadangan bahagian untuk dikurangkan | `suggestCuts` | `lib/utils/projection.dart:120` |

```dart
ratio = dailyLimitCents / plannedDailyCents;
if (ratio < survivalRatio) {
  level = SurvivalLevel.survival;
} else if (ratio < cautionRatio) {
  level = SurvivalLevel.caution;
} else {
  level = SurvivalLevel.healthy;
}
```

**Maksud:** bandingkan had sekarang dengan had asal. Semakan wang habis (Critical) dibuat sebelum bahagian ini.

### 3.4 Amaran dan status bajet

| Bahagian | Fungsi | Lokasi |
|---|---|---|
| Had amaran 80% | `budgetWarningPercent` | `lib/utils/budget_calculator.dart:13` |
| Tentukan tahap bajet | `budgetLevelFor` | `lib/utils/budget_calculator.dart:15` |
| Kira belanja setiap bajet | `calculateBudgetStatuses` | `lib/utils/budget_calculator.dart:52` |
| Elak yuran dikira dua kali | `overallBudgetExcludedKeys` | `lib/utils/budget_calculator.dart:40` |
| Hasilkan mesej amaran | `buildAlerts` | `lib/utils/alert_rules.dart:19` |

### 3.5 Pengiraan lain

| Bahagian | Fungsi | Lokasi |
|---|---|---|
| Unjuran simpanan hujung semester | `projectSemesterSavings` | `lib/utils/auto_budget.dart:299` |
| Elak pendapatan dikira dua kali | `extraIncomeBetween` | `lib/utils/finance_calculator.dart:225` |
| Bahagi bil sama rata | `splitEqually` | `lib/utils/shared_split.dart:28` |
| Jumlah ikut kategori (Laporan) | `categoryTotals` | `lib/utils/report_calculator.dart:22` |
| Pendapatan lawan belanja 6 bulan | `monthlyFlows` | `lib/utils/report_calculator.dart:76` |
| Ayat ringkasan perbelanjaan | `buildSpendingInsight` | `lib/utils/finance_calculator.dart:466` |
| Kumpulkan kategori | `groupSpending` | `lib/utils/finance_calculator.dart:443` |
| Tukar teks kepada sen | `parseInput` | `lib/utils/money.dart:32` |
| Papar "RM 1,234.50" | `format` | `lib/utils/money.dart:51` |
| Bahagi wang | `divide` | `lib/utils/money.dart:70` |

---

## 4. Warna, fon dan reka bentuk

### 4.1 Warna utama
Semua warna utama berada dalam **satu fail**: `lib/theme/app_colors.dart`. Skrin memanggil nama warna, contohnya `AppColors.gold`.

| Kegunaan | Nama | Kod warna | Lokasi |
|---|---|---|---|
| Latar belakang | `background` | #0C0B1C | `lib/theme/app_colors.dart:23` |
| Kad dan borang | `surface` | #1A1835 | `lib/theme/app_colors.dart:24` |
| Bulatan ikon, cip | `surfaceHigh` | #28254D | `lib/theme/app_colors.dart:25` |
| Bar navigasi bawah | `navBar` | #121126 | `lib/theme/app_colors.dart:26` |
| Cahaya ungu di Home | `glow` | #2C2660 | `lib/theme/app_colors.dart:28` |
| Emas (warna utama) | `gold` | #F4B740 | `lib/theme/app_colors.dart:32` |
| Teks atas emas | `onPrimary` | #15142A | `lib/theme/app_colors.dart:34` |
| Teal (baik, pendapatan) | `teal` | #1CC6D6 | `lib/theme/app_colors.dart:46` |
| Oren (amaran) | `orange` | #F2905F | `lib/theme/app_colors.dart:47` |
| Merah (terlebih) | `red` | #FF7B7B | `lib/theme/app_colors.dart:88` |
| Teks utama | `ink` | #F3F1FA | `lib/theme/app_colors.dart:70` |
| Teks kedua | `muted` | #B9B5CF | `lib/theme/app_colors.dart:53` |

**Cara baca `Color(0xFFF4B740)`:** `FF` pertama bermaksud legap sepenuhnya. `F4B740` ialah kod warna biasa.

**Jika panel nampak nama `green700` tetapi warnanya emas:**
> Reka bentuk awal berwarna hijau. Apabila tema bertukar, saya mengekalkan nama lama dan menukar nilainya di satu tempat, supaya semua skrin bertukar serentak.

Lihat `green700` di `lib/theme/app_colors.dart:58`.

### 4.2 Tema dan fon

| Bahagian | Nama | Lokasi |
|---|---|---|
| Tema seluruh aplikasi | `buildAppTheme` | `lib/theme/app_theme.dart:31` |
| Tema digunakan pada aplikasi | `buildAppTheme` | `lib/main.dart:56` |
| Fon DM Sans dan Syne | `class AppFonts` | `lib/theme/app_theme.dart:8` |
| Enam saiz teks | `class AppText` | `lib/theme/app_theme.dart:15` |
| Bucu butang | `appButtonShape` | `lib/theme/app_theme.dart:29` |
| Gaya bar navigasi | `navigationBarTheme` | `lib/theme/app_theme.dart:98` |
| Butang "Tambah" terapung | `floatingActionButtonTheme` | `lib/theme/app_theme.dart:90` |
| Gaya suis | `switchTheme` | `lib/theme/app_theme.dart:134` |

### 4.3 Warna yang berubah ikut keadaan

| Bahagian | Fungsi | Lokasi | Peraturan |
|---|---|---|---|
| Bar bajet | `budgetColor` | `lib/widgets/budget_cards.dart:14` | Teal bawah 80%, oren dari 80%, merah dari 100% |
| Gelang wang di Home | `moneyColor` | `lib/widgets/dashboard/semester_ring_hero.dart:51` | Emas biasa, oren amaran, merah terlebih |
| Status Survival Mode | `AppColors.teal` | `lib/screens/survival_detail_screen.dart:23` | Teal, oren, merah ikut tahap |
| Jumlah transaksi | `t.isIncome` | `lib/widgets/transaction_tile.dart:76` | Teal untuk pendapatan, putih untuk belanja |
| Warna kumpulan kategori | `groupFood` | `lib/constants/spending_groups.dart:21` | Satu warna setiap kumpulan |

### 4.4 Komponen reka bentuk

| Yang dilihat pada skrin | Komponen | Lokasi |
|---|---|---|
| Gelang berganda di Home | `class DoubleRing` | `lib/widgets/design_a.dart:191` |
| Panel gelang dan "Boleh belanja" | `class SemesterRingHero` | `lib/widgets/dashboard/semester_ring_hero.dart:17` |
| Suis Hari/Minggu/Bulan | `class SegmentTrack` | `lib/widgets/design_a.dart:245` |
| Cahaya ungu di belakang gelang | `RadialGradient` | `lib/screens/home_screen.dart:116` |
| Kad bercahaya | `class GlowCard` | `lib/widgets/design_a.dart:308` |
| Kad baki bajet | `class OverallBudgetCard` | `lib/widgets/budget_cards.dart:112` |
| Baris bajet kategori | `class CategoryBudgetRow` | `lib/widgets/budget_cards.dart:195` |
| Kad bajet automatik | `class AutoBudgetCard` | `lib/widgets/budget_cards.dart:262` |
| Bar kategori di Laporan | `class BarRow` | `lib/widgets/design_a.dart:525` |
| Carta bar | `class SimpleBarChart` | `lib/widgets/simple_bar_chart.dart:11` |
| Butang emas | `class PrimaryButton` | `lib/widgets/form_fields.dart:315` |
| Butang bergaris | `class SecondaryButton` | `lib/widgets/form_fields.dart:352` |
| Butang merah (padam) | `class DangerButton` | `lib/widgets/form_layout.dart:129` |
| Medan teks | `class AppTextField` | `lib/widgets/form_fields.dart:89` |
| Medan wang | `class MoneyField` | `lib/widgets/form_fields.dart:464` |
| Baris transaksi | `class TransactionTile` | `lib/widgets/transaction_tile.dart:12` |
| Ikon kategori | `categoryIcon` | `lib/constants/category_icons.dart:31` |
| Logo syiling, topi graduasi dan dompet | `class SemSaverLogoPainter` | `lib/widgets/semsaver_logo.dart:34` |
| Avatar kucing | `class CatAvatar` | `lib/widgets/cat_avatar.dart:40` |
| Bar navigasi bawah | `NavigationBar(` | `lib/screens/main_tabs.dart:118` |

**Tentang logo:** logo dilukis dengan kod, bukan fail gambar. Ikon telefon dijana daripada lukisan yang sama melalui `tool/generate_app_icons.dart`.

---

## 5. Apa jadi apabila pengguna menyimpan transaksi

Soalan ini biasa ditanya kerana ia menguji kefahaman seluruh sistem.

| Langkah | Apa berlaku | Kod | Lokasi |
|---|---|---|---|
| 1 | Pelajar tekan Simpan dalam Quick Add | `addTransaction` | `lib/screens/quick_add_sheet.dart:128` |
| 2 | Provider menerima data | `addTransaction` | `lib/providers/dashboard_provider.dart:569` |
| 3 | Repository menghantar ke Supabase | `insert` | `lib/repositories/transaction_repository.dart:40` |
| 4 | Pangkalan data menyemak kategori | `validate_transaction_category` | `supabase/migrations/0001_initial_schema.sql:192` |
| 5 | RLS menyemak pemilik | `foreach t in array` | `supabase/migrations/0001_initial_schema.sql:407` |
| 6 | Semua data dimuat semula | `refresh` | `lib/providers/dashboard_provider.dart:206` |
| 7 | Baki, bajet dan amaran dikira semula | `_calculate` | `lib/providers/dashboard_provider.dart:462` |
| 8 | Home dilukis semula | `context.watch<DashboardProvider>` | `lib/screens/home_screen.dart:89` |

**Ayat untuk panel:**
> Selepas data berubah, provider memanggil `notifyListeners`. Skrin yang menggunakan `context.watch` akan dilukis semula secara automatik.

---

## 6. Log masuk dan keselamatan

| Bahagian | Fungsi | Lokasi |
|---|---|---|
| Log masuk | `signIn` | `lib/services/auth_service.dart:22` |
| Daftar pelajar | `registerStudent` | `lib/services/auth_service.dart:31` |
| Hantar kod lupa kata laluan | `sendPasswordResetCode` | `lib/services/auth_service.dart:67` |
| Set kata laluan dengan kod | `resetPasswordWithCode` | `lib/services/auth_service.dart:77` |
| Tukar kata laluan | `changePassword` | `lib/services/auth_service.dart:120` |
| Padam akaun | `deleteAccount` | `lib/services/auth_service.dart:128` |
| Pilih Welcome atau Home | `class AuthGate` | `lib/screens/auth_gate.dart:16` |
| Semakan e-mel | `email` | `lib/utils/validators.dart:18` |
| Semakan kata laluan baharu | `newPassword` | `lib/utils/validators.dart:35` |
| Kunci Supabase dari luar kod | `class Env` | `lib/config/env.dart:9` |
| Sambungan ke Supabase | `Supabase.initialize` | `lib/main.dart:30` |
| Mesej ralat mesra pengguna | `friendlyErrorMessage` | `lib/utils/error_messages.dart:8` |

**Syarat kata laluan baharu:** sekurang-kurangnya 8 aksara, ada huruf dan nombor.

**Penting:** jangan buka `env.json` semasa membentang. Tunjukkan `env.example.json`.

---

## 7. Pangkalan data

### 7.1 Jadual

| Jadual | Kegunaan | Lokasi |
|---|---|---|
| `profiles` | Profil pelajar | `supabase/migrations/0001_initial_schema.sql:36` |
| `categories` | Kategori | `supabase/migrations/0001_initial_schema.sql:92` |
| `shared_expenses` | Kongsi belanja | `supabase/migrations/0001_initial_schema.sql:144` |
| `transactions` | Pendapatan dan belanja | `supabase/migrations/0001_initial_schema.sql:165` |
| `monthly_budgets` | Bajet bulanan | `supabase/migrations/0001_initial_schema.sql:221` |
| `semester_plans` | Pelan semester | `supabase/migrations/0001_initial_schema.sql:241` |
| `allowance_periods` | Elaun | `supabase/migrations/0001_initial_schema.sql:269` |
| `savings_goals` | Matlamat simpanan | `supabase/migrations/0001_initial_schema.sql:299` |
| `savings_contributions` | Wang masuk ke matlamat | `supabase/migrations/0001_initial_schema.sql:315` |
| `notifications` | Amaran | `supabase/migrations/0001_initial_schema.sql:335` |
| `quiz_results` | Markah kuiz | `supabase/migrations/0001_initial_schema.sql:355` |
| `recurring_transactions` | Transaksi berulang | `supabase/migrations/0002_recurring_transactions.sql:27` |

### 7.2 Peraturan dan fungsi

| Bahagian | Nama | Lokasi |
|---|---|---|
| RLS untuk lapan jadual | `foreach t in array` | `supabase/migrations/0001_initial_schema.sql:407` |
| RLS untuk profil | `profiles_select_own` | `supabase/migrations/0001_initial_schema.sql:384` |
| Cipta profil semasa daftar | `handle_new_user` | `supabase/migrations/0001_initial_schema.sql:59` |
| Semak pemilik kategori bajet | `validate_budget_category` | `supabase/migrations/0009_delete_my_account.sql:92` |
| Set semula data | `reset_my_data` | `supabase/migrations/0005_delete_and_reset.sql:80` |
| Padam akaun | `delete_my_account` | `supabase/migrations/0009_delete_my_account.sql:37` |
| Gambar profil peribadi | `profile photos: owner can view` | `supabase/migrations/0011_profile_photo.sql:42` |

Bentuk asas peraturan RLS:

```sql
using ((select auth.uid()) = user_id)
```

**Maksud:** `auth.uid()` ialah ID pengguna yang sedang log masuk. Rekod hanya boleh dicapai jika ID itu sama dengan pemilik rekod.

---

## 8. Ciri lain

| Ciri | Fungsi | Lokasi |
|---|---|---|
| Cadangan kategori daripada teks | `suggestCategory` | `lib/utils/quick_entry.dart:118` |
| Senarai kata kunci, contoh "grab" | `_expenseKeywords` | `lib/utils/quick_entry.dart:83` |
| Elaun diperbaharui sendiri | `planRenewals` | `lib/utils/allowance_renewal.dart:30` |
| Transaksi berulang | `dueOccurrences` | `lib/utils/recurring_scheduler.dart:35` |
| Kesan corak perbelanjaan | `detectMonthlyPatterns` | `lib/utils/pattern_detector.dart:44` |
| Rancang peringatan | `planReminders` | `lib/utils/reminder_planner.dart:50` |
| Papar notifikasi Android | `showAlerts` | `lib/services/local_notification_service.dart:73` |
| Tukar bahasa | `setLanguage` | `lib/l10n/app_language.dart:57` |
| Kamus dua bahasa | `String _t(` | `lib/l10n/app_strings.dart:32` |
| Markah lulus kuiz 60% | `quizPassMark` | `lib/content/learn_content.dart:14` |
| Cadangan topik Learn | `recommendTopic` | `lib/utils/learn_progress.dart:54` |
| Potong gambar profil | `squareProfilePhoto` | `lib/utils/profile_photo.dart:13` |

---

## 9. Ujian

| Ujian | Lokasi |
|---|---|
| Kiraan elaun, semester dan Survival Mode | `test/finance_calculator_test.dart` |
| Bajet automatik dan simpanan | `test/phase51_auto_budget_test.dart` |
| Wang dan pembundaran | `test/money_test.dart` |
| Semakan borang | `test/validators_test.dart` |
| Paparan skrin dalam dua bahasa | `test/design_c3_test.dart` |
| Pengasingan data antara pelajar | `supabase/tests/phase6_isolation_test.sql` |

Contoh yang mudah diterangkan ialah `requirement example` di `test/finance_calculator_test.dart:109`: baki RM 600 dengan 30 hari menghasilkan RM 20 sehari.

Untuk menjalankan satu ujian dengan cepat di hadapan panel:

```powershell
flutter test test/finance_calculator_test.dart
```

---

## 10. Jika panel minta ubah sesuatu secara langsung

| Permintaan | Apa perlu diubah | Lokasi |
|---|---|---|
| Tukar warna utama | Nilai `gold` | `lib/theme/app_colors.dart:32` |
| Tukar warna latar | Nilai `background` | `lib/theme/app_colors.dart:23` |
| Amaran bajet pada 70% (teks "80%" dalam mesej tidak ikut berubah) | Nilai `budgetWarningPercent` | `lib/utils/budget_calculator.dart:13` |
| Cadangan simpanan 15% | Nilai `suggestedSavingsPercent` | `lib/utils/auto_budget.dart:47` |
| Ubah had Survival Mode | Nilai `survivalRatio` | `lib/utils/finance_calculator.dart:359` |
| Lulus kuiz pada 80% | Nilai `quizPassMark` | `lib/content/learn_content.dart:14` |

Selepas mengubah nilai, tekan `R` (huruf besar) dalam terminal `flutter run` untuk mula semula aplikasi. Kembalikan nilai asal selepas demo, kerana ujian automatik mungkin gagal apabila peraturan berubah.

### Jika terlupa lokasi
> Pengiraan semuanya berada dalam folder `utils`, dan reka bentuk dalam folder `theme` dan `widgets`. Izinkan saya mencarinya.

Kemudian tekan `Ctrl + Shift + F` dan taip nama ciri dalam Inggeris, contohnya `budget` atau `survival`.
