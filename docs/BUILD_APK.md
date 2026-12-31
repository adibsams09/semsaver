# Panduan bina APK untuk responden UAT

Panduan ini untuk pembangun (anda). Ia menerangkan cara membina fail APK SemSaver,
menyemak bahawa tiada kunci rahsia di dalamnya, dan menghantarnya kepada responden UAT.

> Ringkas: `flutter build apk --release --dart-define-from-file=env.json`
> → fail di `build/app/outputs/flutter-apk/app-release.apk`.

---

## 1. Semak sebelum bina (wajib)

### 1a. `env.json` hanya mengandungi kunci awam

Buka `env.json` (fail ini **tidak** masuk Git). Ia mesti ada **dua** nilai sahaja:

| Kunci | Nilai yang betul | Nilai yang SALAH (jangan sekali-kali) |
|---|---|---|
| `SUPABASE_URL` | `https://xxxx.supabase.co` | — |
| `SUPABASE_ANON_KEY` | Publishable key (bermula `sb_publishable_…`) atau anon key lama | Secret key (`sb_secret_…`) atau service_role key |

Kenapa penting: semua nilai dalam `env.json` **dibenamkan ke dalam APK**. Sesiapa yang ada
APK boleh membacanya. Publishable/anon key memang direka untuk didedahkan, kerana data setiap
pelajar dilindungi oleh Row Level Security (RLS) — rujuk ujian pengasingan 80/80 dalam
`supabase/tests/phase6_isolation_test_output_2026-12-04.txt`. Secret / service_role key pula
**memintas RLS**, jadi ia tidak boleh berada dalam aplikasi.

Cara semak cepat: di Supabase → **Project Settings → API Keys**, pastikan nilai dalam
`env.json` sama dengan baris **Publishable key**, bukan **Secret keys**.

### 1b. Tetapan Supabase untuk responden

- **Migration 0001–0011 sudah dijalankan** (lihat `docs/SUPABASE_SETUP.md`).
- **Confirm email dimatikan** (Authentication → Sign In / Providers → Email). SMTP lalai
  Supabase hanya menghantar email kepada ahli pasukan projek anda, jadi responden tidak akan
  menerima email pengesahan. Rujuk bahagian 3a dalam `docs/SUPABASE_SETUP.md`.
- **Projek percuma dijeda selepas 7 hari tanpa aktiviti.** Buka app atau dashboard Supabase
  sehari dua sebelum sesi UAT. Jika projek sudah dijeda: Dashboard → pilih projek →
  **Resume project** (data kekal).
- Forgot password **belum** disediakan (tugasan terakhir projek). Beritahu responden supaya
  mencatat kata laluan mereka.

### 1c. Kod lulus semakan

```powershell
flutter analyze
flutter test
```

Kedua-duanya mesti lulus (No issues found / All tests passed) sebelum bina APK.

---

## 2. Bina APK

Dalam folder `mybudget_flutter` (PowerShell):

```powershell
flutter clean
flutter pub get
flutter build apk --release --dart-define-from-file=env.json
```

Hasil: `build\app\outputs\flutter-apk\app-release.apk` (satu fail untuk semua telefon Android).

> Jika terlupa `--dart-define-from-file=env.json`, app akan dibuka tetapi tidak dapat
> bersambung ke Supabase. Bina semula dengan arahan penuh di atas.

### Nombor versi

Setiap kali menghantar APK baharu kepada responden, naikkan versi dalam `pubspec.yaml`:

```yaml
version: 1.0.0+1   # → 1.0.1+2 untuk APK seterusnya (nombor selepas + mesti naik)
```

Android hanya membenarkan "update" jika nombor selepas `+` lebih besar daripada yang dipasang.

### Tentang tandatangan (signing)

Buat masa ini `android/app/build.gradle.kts` menandatangani APK release dengan **kunci debug**.
Ini memadai untuk UAT (pasang terus, bukan Google Play). Dua perkara perlu tahu:

1. Kunci debug ada pada komputer anda sahaja. Bina semua APK UAT dari **komputer yang sama**,
   supaya responden boleh terus "update" tanpa memadam app.
2. Jika kelak anda bertukar kepada kunci release sendiri (keystore), responden perlu
   **nyahpasang** versi lama dahulu. Data mereka selamat kerana ia disimpan di Supabase,
   bukan dalam telefon.

---

## 3. Uji APK sendiri dahulu

1. Pasang `app-release.apk` pada telefon anda sendiri (nyahpasang versi debug dahulu jika
   pemasangan ditolak).
2. Daftar **akaun ujian baharu** dan lalui Setup sehingga Home.
3. Tambah satu perbelanjaan dan semak ia muncul di Transactions.
4. Padam akaun ujian itu (Profile → Privacy & security) jika tidak diperlukan lagi.

---

## 4. Hantar kepada responden

1. Muat naik `app-release.apk` ke Google Drive (atau hantar terus melalui WhatsApp/Telegram).
   Namakan semula, contohnya `SemSaver-1.0.1.apk`, supaya versi jelas.
2. Arahan kepada responden (boleh salin):

   > 1. Muat turun fail `SemSaver-x.x.x.apk`.
   > 2. Buka fail itu. Jika diminta, benarkan **"Install unknown apps"** untuk aplikasi yang
   >    digunakan untuk membuka fail (contohnya Drive atau Files).
   > 3. Jika Google Play Protect memaparkan amaran, pilih **More details → Install anyway**.
   >    Amaran ini biasa bagi aplikasi yang tidak dimuat turun dari Play Store.
   > 4. Buka SemSaver, pilih **Create student account**, dan ikut langkah Setup.
   > 5. Benarkan notifikasi jika ditanya (boleh ditukar kemudian dalam Profile).

3. Jangan kongsi `env.json`, kata laluan Supabase atau akses dashboard dengan responden.

---

## 5. Selepas UAT

- Data responden kekal dalam Supabase. Jangan padam atau ubah data mereka tanpa kebenaran.
- Jika responden mahu datanya dipadam, minta mereka guna **Profile → Privacy & security →
  Delete account** (memadam semua rekod mereka sendiri).
- Untuk laporan, gunakan jawapan borang (UAT/SUS) sahaja. Jangan salin data kewangan
  peribadi responden ke dalam laporan.
