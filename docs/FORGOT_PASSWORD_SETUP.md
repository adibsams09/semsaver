# Sediakan "Forgot password" (Custom SMTP + kod OTP)

Diluluskan 04/12/2026 (Fasa 6, pilihan (i)). **Tiada perubahan kod diperlukan**: skrin *Forgot password*
dalam aplikasi sudah meminta kod daripada email. Yang perlu ialah Supabase menghantar email itu
kepada **semua** pengguna, dan templat email mengandungi kod.

## Kenapa perlu

- Tanpa custom SMTP, Supabase hanya menghantar email kepada ahli pasukan projek (anda sendiri).
  Peserta UAT tidak akan menerima kod.
- Sejak 3 Jun 2026, projek percuma baharu yang guna email lalai Supabase tidak boleh mengubah templat
  email. Dengan custom SMTP, templat boleh diubah semula.

Sumber: [Supabase — Send emails with custom SMTP](https://supabase.com/docs/guides/auth/auth-smtp),
[Supabase changelog 3 Jun 2026](https://supabase.com/changelog/46599-changes-to-email-template-customisation-on-free-tier).

---

## Langkah 1 — Pilih penyedia SMTP

| Pilihan | Sesuai untuk | Perlu domain sendiri? |
|---|---|---|
| **A. Gmail + App Password** (disyorkan untuk FYP) | UAT dan demo, bilangan email kecil | Tidak |
| B. Brevo / Resend / lain-lain | Aplikasi sebenar | Ya — Brevo mensyaratkan pengirim pada domain yang disahkan (SPF/DKIM) |

> Cadangan: cipta **akaun Gmail khas untuk projek** (cth. `mybudget.fyp@gmail.com`), bukan akaun peribadi.

### A. Gmail + App Password

1. Log masuk akaun Gmail projek → <https://myaccount.google.com/security>.
2. Hidupkan **2-Step Verification** (wajib — tanpa ini halaman App passwords tidak muncul).
3. Buka <https://myaccount.google.com/apppasswords> → isi nama (cth. `Supabase SemSaver`) → **Create**.
4. Salin kata laluan **16 aksara** yang dipaparkan. **Jangan** simpan dalam kod, `env.json`, Git atau
   screenshot. Jika terdedah: buang di halaman App passwords dan cipta yang baharu.
   (Nota: Google membatalkan semua App Password apabila kata laluan akaun Google ditukar.)

### B. Brevo (jika ada domain)

Ikut <https://developers.brevo.com/docs/supabase-smtp-integration>: sahkan domain (SPF + DKIM), cipta
pengirim pada domain itu, jana **SMTP key** di *Settings → SMTP & API*. Host `smtp-relay.brevo.com`,
port `587`, username = email log masuk Brevo, password = SMTP key.

---

## Langkah 2 — Masukkan tetapan SMTP dalam Supabase

Supabase Dashboard → projek anda → **Authentication → Emails → SMTP Settings** → hidupkan
**Enable custom SMTP**:

| Medan | Gmail (A) |
|---|---|
| Sender email address | alamat Gmail projek |
| Sender name | `SemSaver` |
| Host | `smtp.gmail.com` |
| Port number | `587` (atau `465`) |
| Minimum interval per user | `60` (lalai) |
| Username | alamat Gmail projek (penuh) |
| Password | App Password 16 aksara dari Langkah 1 |

Klik **Save changes**. Selepas custom SMTP dihidupkan, had lalai ialah **30 email sejam**
(boleh diubah di **Authentication → Rate Limits**).

---

## Langkah 3 — Ubah templat "Reset password" supaya ada kod

**Authentication → Emails → Templates → Reset password**

- **Subject:** `Your SemSaver password reset code`
- **Body** (salin semua):

```html
<h2>Reset your SemSaver password</h2>
<p>Use this code in the SemSaver app to set a new password:</p>
<p style="font-size:28px;font-weight:bold;letter-spacing:4px">{{ .Token }}</p>
<p>The code expires after a short time. If you did not ask to reset your password, you can ignore this email.</p>
```

`{{ .Token }}` ialah kod OTP. Jangan padam atau ubah ejaannya. Klik **Save**.

> Semak juga **Authentication → Providers/Sign In → Email → Email OTP Length**. Skrin aplikasi menerima
> kod sehingga 8 digit, jadi 6 atau 8 kedua-duanya boleh.

---

## Langkah 4 — Uji

1. Dalam aplikasi: **Log in → Forgot password?** → masukkan email akaun ujian (bukan Gmail projek).
2. Email "Your SemSaver password reset code" sepatutnya sampai dalam beberapa minit. Semak folder **Spam**.
3. Masukkan kod + kata laluan baharu → log masuk dengan kata laluan baharu.

**Jika email tidak sampai**

| Gejala | Kemungkinan punca |
|---|---|
| Mesej "We could not send the email right now" | Tetapan SMTP salah (host/port/username/App Password), atau custom SMTP belum disimpan |
| "Too many attempts" | Had 30 email/jam atau 60 saat per pengguna — tunggu sebentar |
| Email masuk Spam | Biasa untuk Gmail biasa; minta peserta UAT semak Spam |
| Kod ditolak | Kod tamat tempoh atau sudah digunakan — tekan **Resend code** |
