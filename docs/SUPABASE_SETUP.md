# Panduan Persediaan Supabase — SemSaver

Ikut langkah ini **sekali sahaja** untuk menyambungkan aplikasi kepada Supabase.
Nama menu dalam dashboard Supabase mungkin berbeza sedikit mengikut versi.

---

## 1. Cipta projek Supabase

1. Pergi ke https://supabase.com dan log masuk (boleh guna akaun GitHub).
2. Klik **New project**. Pilih nama (cth. `mybudget-fyp`), tetapkan kata laluan pangkalan data
   (simpan di tempat selamat), dan pilih region **Southeast Asia (Singapore)** supaya lebih laju dari Malaysia.
3. Tunggu sehingga projek siap (1–2 minit).

## 2. Jalankan skrip pangkalan data (migration)

1. Dalam dashboard, buka **SQL Editor** → **New query**.
2. Buka fail `supabase/migrations/0001_initial_schema.sql` dalam VS Code, salin **semua**, tampal ke SQL Editor.
3. Klik **Run**. Anda patut nampak `Success. No rows returned`.
4. Semak di **Table Editor**: patut ada 11 jadual (`profiles`, `categories`, `transactions`, …)
   dan jadual `categories` patut ada 24 baris.

> Skrip ini **hanya mencipta** jadual. Ia tidak memadam apa-apa. Ia berjalan dalam satu
> transaksi — jika ada ralat, tiada apa yang berubah. **Jalankan sekali sahaja.** Jika dijalankan
> kali kedua, ia akan gagal dengan ralat "already exists" (ini selamat, tiada data rosak).

### 2b. Migration 0002 (Fasa 3: rekod berulang)

Selepas `0001_initial_schema.sql` berjaya, jalankan juga
`supabase/migrations/0002_recurring_transactions.sql` dengan cara yang sama (SQL Editor → New query →
tampal → **Run**). Skrip ini menambah jadual `recurring_transactions`, lajur `transactions.recurring_id`,
dan semakan pemilikan. **Tiada data dipadam.** Jalankan **sekali sahaja**.

Semak di **Table Editor**: patut ada 12 jadual (termasuk `recurring_transactions`).

### 2c. Migration 0003 (Fasa 4: tetapan notifikasi + kategori Utilities)

Jalankan `supabase/migrations/0003_notifications_and_utilities.sql` dengan cara yang sama. **Salin ISI fail,
bukan nama fail.** Skrip menambah 3 lajur tetapan notifikasi dalam `profiles` dan kategori
"Utilities (Electricity & Water)". Tiada data dipadam. Jalankan sekali sahaja.

### 2d. Migration 0004 (Fasa 4.5: elaun automatik)

Jalankan `supabase/migrations/0004_allowance_auto_renew.sql` dengan cara yang sama (**salin ISI fail**). Skrip
menambah `allowance_periods.auto_renew` dan `profiles.last_budget_copy_month`. Tiada data dipadam. Sekali sahaja.

### 2e. Migration 0005 (Fasa 4.6: padam elaun & reset data)

Jalankan `supabase/migrations/0005_delete_and_reset.sql` dengan cara yang sama (**salin ISI fail**). Skrip
menambah dua fungsi: `delete_allowance_period` dan `reset_my_data`. Menjalankan skrip **tidak memadam apa-apa
data**; data hanya dipadam apabila pelajar sendiri menekan butang dalam aplikasi. Kedua-dua fungsi tertakluk
kepada RLS, jadi pelajar hanya boleh memadam data sendiri. Sekali sahaja.

### 2f. Migration 0006 (Fasa 5.1: bajet automatik)

Jalankan `supabase/migrations/0006_auto_budget.sql` dengan cara yang sama (**salin ISI fail**). Skrip menambah
`monthly_budgets.is_auto` dan `profiles.auto_budget` (lalai: hidup). Tiada data dipadam atau diubah. Sekali sahaja.

### 2g. Migration 0007 (Fasa 5.2: sasaran simpanan bulanan)

Jalankan `supabase/migrations/0007_monthly_savings_target.sql` dengan cara yang sama (**salin ISI fail**). Skrip
menambah `profiles.monthly_savings_target` (kosong = ikut cadangan SemSaver). Tiada data dipadam. Sekali sahaja.

### 2h. Migration 0008 (Fasa 5.3: bil bulanan dalam semester plan)

Jalankan `supabase/migrations/0008_semester_monthly_bills.sql` dengan cara yang sama (**salin ISI fail**). Skrip
menambah 4 lajur bil bulanan pada `semester_plans` (lalai 0). Tiada data dipadam. Sekali sahaja.

### 2i. Migration 0009 (Fasa 6: padam akaun + pembaikan pemilikan)

Jalankan `supabase/migrations/0009_delete_my_account.sql` dengan cara yang sama (**salin ISI fail**). Skrip
menambah fungsi `delete_my_account` dan dua semakan pemilikan (allowance → semester plan, bajet → kategori).
Amaran "destructive operations" akan keluar kerana ada perkataan `delete` dalam fungsi — **tekan Run query**;
menjalankan skrip tidak memadam apa-apa data. Sekali sahaja.

### 2j. Migration 0010 (avatar kucing)

Jalankan `supabase/migrations/0010_cat_avatar.sql` dengan cara yang sama (**salin ISI fail**). Skrip menambah
`profiles.avatar_key`. Tiada data dipadam. Sekali sahaja.

### 2k. Migration 0011 (gambar profil sendiri)

Jalankan `supabase/migrations/0011_profile_photo.sql` dengan cara yang sama (**salin ISI fail**), selepas 0010.
Skrip menambah `profiles.photo_path`, bucket peribadi `profile-photos` (PNG, maksimum 2 MB) dan 3 polisi supaya
setiap pelajar hanya boleh melihat, menambah dan memadam gambar dalam foldernya sendiri. Jika amaran
"destructive operations" keluar, ia kerana perkataan `drop ... if exists` dan `delete` dalam polisi; tiada
data dipadam. Semak selepas itu: **Storage** → `profile-photos` tidak bertanda *Public*.

## 3. Tetapan Authentication

### 3a. Pengesahan email (Confirm email)

Buka **Authentication → Sign In / Providers → Email**.

**Penting:** Perkhidmatan email lalai Supabase **hanya menghantar email kepada ahli pasukan projek
anda** dan had kadarnya sangat rendah. Maksudnya, jika "Confirm email" dihidupkan tanpa SMTP sendiri,
responden UAT **tidak dapat mendaftar**.

Pilihan:

| Pilihan | Bila sesuai |
|---|---|
| **Matikan "Confirm email"** (disyorkan untuk pembangunan & UAT) | Pendaftaran terus log masuk. Tiada email diperlukan. |
| Hidupkan "Confirm email" **dan** sediakan Custom SMTP (cth. Brevo/Resend percuma) | Jika penyelia mahu pengesahan email sebenar. |

Aplikasi menyokong kedua-dua cara secara automatik.

### 3b. Templat email Reset Password (dikunci pada pelan percuma)

**Dikemas kini 26/11/2026:** Sejak Jun 2026, projek Supabase **percuma** yang baru dicipta dan
menggunakan email lalai Supabase **tidak boleh mengedit templat email**. Templat Reset Password
dikunci kepada pautan (`{{ .ConfirmationURL }}`), jadi kod 6 digit (`{{ .Token }}`) yang digunakan
oleh skrin *Forgot password* dalam aplikasi tidak dihantar.

- **Dikemas kini 04/12/2026:** keputusan dibuat — **Custom SMTP + kod OTP**. Ikut panduan penuh dalam
  **`docs/FORGOT_PASSWORD_SETUP.md`** (Gmail + App Password tanpa domain, atau Brevo jika ada domain).

## 4. Sambungkan aplikasi Flutter

1. Dalam dashboard, buka **Project Settings → API** (atau **API Keys**).
2. Salin:
   - **Project URL** (cth. `https://abcdxyz.supabase.co`)
   - **anon / public key** atau **publishable key** (`sb_publishable_...`)
3. Dalam folder projek, salin `env.example.json` kepada fail baharu **`env.json`** dan isi:

   ```json
   {
     "SUPABASE_URL": "https://abcdxyz.supabase.co",
     "SUPABASE_ANON_KEY": "sb_publishable_..."
   }
   ```

   **Kesilapan biasa:** URL mesti berakhir dengan `.supabase.co` sahaja — **jangan** tambah `/` atau
   `/rest/v1/` di hujung (ralat: *Invalid path specified in request URL*). Project URL boleh didapati
   melalui butang **Connect** di dashboard, atau bina daripada ID projek dalam alamat pelayar:
   `supabase.com/dashboard/project/<ID>` → `https://<ID>.supabase.co`.

> ⚠️ **JANGAN** sekali-kali letak kunci **service_role / secret** dalam aplikasi.
> `env.json` sudah ada dalam `.gitignore` supaya tidak dimuat naik ke GitHub.

## 5. Jalankan aplikasi

- **VS Code:** pilih konfigurasi **SemSaver** dalam panel *Run and Debug*, kemudian tekan F5.
- **Terminal:**

  ```bash
  flutter run --dart-define-from-file=env.json
  ```

Jika anda nampak skrin "Supabase is not configured", bermakna `env.json` tidak dibaca —
pastikan anda menjalankan dengan konfigurasi di atas.

## 6. Jika build Android gagal (Gradle crash / kehabisan memori)

Jika keluar *"Gradle build daemon disappeared unexpectedly"*, tetapkan `android/gradle.properties` kepada:

```
org.gradle.jvmargs=-Xmx2G -XX:MaxMetaspaceSize=1G -XX:+HeapDumpOnOutOfMemoryError -Dfile.encoding=UTF-8
android.useAndroidX=true
android.enableJetifier=true
```

Tutup Android Studio dan aplikasi berat lain semasa build. Elakkan meletakkan projek dalam folder
OneDrive jika berlaku ralat fail dikunci.

## 7. Kebenaran Internet untuk APK release (untuk UAT)

> Sejak Fasa 4, `android/app/src/main/AndroidManifest.xml` dalam projek sudah mengandungi kebenaran ini.

Mod debug sudah ada kebenaran internet, tetapi **APK release tidak**. Sebelum membina APK untuk UAT,
buka `android/app/src/main/AndroidManifest.xml` dan tambah baris ini di atas tag `<application`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

---

## Ujian keselamatan pangkalan data (pilihan, untuk tesis)

Folder `supabase/tests/` mengandungi ujian RLS yang telah dijalankan pada PostgreSQL 16 tempatan
(dengan "stub" yang meniru skema `auth` Supabase). Hasilnya ada dalam
`rls_test_output_2026-11-25.txt`. **Jangan jalankan fail ujian ini pada projek Supabase sebenar** —
ia mencipta pengguna palsu.
