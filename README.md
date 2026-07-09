# Risk Register

Aplikasi **Risk Management / Risk Register** berbasis **Oracle APEX** untuk mengelola siklus risiko perusahaan secara menyeluruh — mulai dari identifikasi, penilaian (inherent, residual, expected), pemantauan via heatmap, hingga pelaporan insiden dan approval workflow.

Dibangun oleh **Manuel Nicholas (PANDAWA)** — Release 1.0.

---

## ⚠️ Disclaimer

> **Aplikasi ini dibuat semata-mata untuk keperluan portofolio dan demo (showcase).**
>
> Versi ini **berbeda secara signifikan** dan tidak mencerminkan aplikasi yang sesungguhnya digunakan di perusahaan tempat penulis bekerja. Seluruh struktur, alur, fitur, dan tampilan telah disederhanakan, dimodifikasi, dan/atau dibuat ulang untuk **menjaga kerahasiaan (confidentiality)** milik perusahaan.
>
> **Seluruh data** yang digunakan di dalam aplikasi ini — termasuk data risiko, insiden, KPI, master data, nama perusahaan/unit, serta pengguna — bersifat **fiktif, contoh (dummy), atau telah dianonimkan**, dan tidak merepresentasikan data nyata, rahasia, atau milik pihak mana pun.
>
> Aplikasi ini tidak dimaksudkan untuk penggunaan produksi dan tidak mengandung informasi rahasia perusahaan apa pun.

---

## Ikhtisar

Risk Register adalah aplikasi enterprise untuk mendokumentasikan dan menilai risiko di seluruh unit organisasi. Aplikasi ini mendukung penilaian risiko berbasis matriks likelihood × impact, visualisasi heatmap per departemen/unit, manajemen KPI, pencatatan insiden, serta kontrol akses berbasis peran (role-based access control). Aplikasi berjalan sebagai **Progressive Web App (PWA)** yang installable dan mendukung push notification.

| Atribut | Nilai |
|---|---|
| Platform | Oracle APEX (Release 26.1.1, compatibility mode 21.2) |
| Application ID | 217526 |
| Alias | `PRITHADEVI101` |
| Workspace | `WKSP_MANUELPORTOFOLIO` |
| Theme | Universal Theme (Theme 42) |
| PWA | Aktif (installable, standalone, push notification) |
| Autentikasi | Oracle APEX Accounts + Custom Authentication |
| Prefix tabel | `XTD_PRTDV_*` |

---

## Fitur Utama

- **Risk Register** — pencatatan risiko dengan mode Admin, Unit Head, Supervisor, dan Non-Admin.
- **Risk Assessment** — penilaian Inherent Risk, Residual Risk, dan Expected Risk berbasis matriks Likelihood × Impact.
- **Risk Heatmap** — visualisasi heatmap matriks per departemen, unit, divisi, dan seluruh organisasi.
- **Risk Library** — pustaka risiko standar yang dapat digunakan ulang.
- **KPI Management** — pembuatan dan review KPI departemen beserta revisinya.
- **Incident Report** — form dan daftar pelaporan insiden.
- **Master Data** — pengelolaan Company, Directorate, Division, Department, Unit, kategori, guidance, status, likelihood, dan impact.
- **Data Load / Upload** — impor data risiko dan risk owner list dari template Excel.
- **Approval Workflow** — workflow persetujuan risk register (`approval_risk_register`).
- **Document Management System** — pengelolaan dokumen dan lampiran.
- **Reporting & Email Reporting** — laporan aktivitas dan risk profile, termasuk pelaporan via email.
- **Role-Based Access Control** — peran Administrator, Contributor, Unit Head, Supervisor, Reader, dan Risk Management.
- **Custom Password Flow** — Forgot Password, Reset Password, dan Change Password.

---

## Kontrol Akses (Peran)

| Peran | Kewenangan |
|---|---|
| Administrator | Akses penuh ke seluruh modul dan konfigurasi |
| Risk Management | Pengelolaan proses risiko lintas unit |
| Unit Head | Risk register dan heatmap pada level unit |
| Supervisor | Risk register dan heatmap pada level supervisi |
| Contributor | Input dan kontribusi data risiko |
| Reader | Akses baca-saja |

---

## Struktur Repository

```
Risk-Register/
├── README.md
├── risk-register.sql          # Full export skrip aplikasi (single file)
├── risk-register.zip          # Arsip export aplikasi
└── risk-register/             # Export APEX (split, SQLcl project format)
    ├── install.sql            # Skrip instalasi utama
    ├── application/
    │   ├── create_application.sql
    │   ├── delete_application.sql
    │   ├── set_environment.sql / end_environment.sql
    │   ├── deployment/         # definition, checks, build options
    │   ├── pages/              # page_00000.sql … page_08888.sql
    │   ├── shared_components/  # navigasi, security, plugins, files, workflow
    │   └── user_interfaces/
    └── workspace/
        └── credentials/        # kredensial push notification
```

---

## Prasyarat

- Oracle Database yang didukung Oracle APEX (mis. Oracle 19c/21c/23ai atau Oracle Autonomous Database).
- **Oracle APEX 24.1+** (dikembangkan pada release 26.1.1, compatibility mode 21.2).
- Workspace APEX dengan hak: `CREATE PROCEDURE`, `CREATE TABLE`, `CREATE TRIGGER`, `CREATE VIEW`.
- ORDS (Oracle REST Data Services) untuk menjalankan aplikasi.
- Opsional: **SQLcl** untuk instalasi via command line.

---

## Instalasi

### Opsi 1 — Import via APEX App Builder (paling mudah)

1. Masuk ke workspace APEX Anda.
2. Buka **App Builder → Import**.
3. Unggah `risk-register.sql` (atau `risk-register.zip`).
4. Ikuti wizard; sesuaikan **Application ID** dan **Schema** bila diperlukan.
5. Jalankan **Install Supporting Objects** agar tabel `XTD_PRTDV_*`, sequence, view, package, dan trigger ikut terpasang.

### Opsi 2 — Instalasi via SQLcl (format split)

```bash
# Login ke skema target
sql user/password@//host:port/service

# Jalankan skrip instalasi dari folder export
@risk-register/install.sql
```

> Catatan: `install.sql` memanggil `set_environment.sql`, membuat aplikasi, memasang plugin, komponen bersama, dan supporting objects secara berurutan.

### Setelah Instalasi

- Verifikasi aplikasi muncul di App Builder dan halaman **Home** (page 1) dapat dibuka.
- Buat/aktifkan user Oracle APEX Accounts untuk login.
- Konfigurasikan kredensial **push notification** bila fitur PWA push akan digunakan.
- Muat master data (Company, Directorate, Division, Department, Unit) sebelum input risiko.

---

## Autentikasi

Aplikasi menggunakan **Oracle APEX Accounts** dengan skema **Custom Authentication** tambahan, dilengkapi alur kata sandi kustom (Forgot Password, Reset Password, New Password, Change Password). Page protection dan checksum (`SH512`) diaktifkan untuk keamanan.

---

## Teknologi

- Oracle APEX (Universal Theme 42, PWA)
- Oracle Database (PL/SQL)
- Plugin: Colorful Inline Popup, Heatmap Report (orclking), serta template component Theme 42 (Avatar, Badge, Button, Comments, Content Row, Media List, Timeline)
- jQuery Clockpicker & Timepicker
- Custom CSS/JS (Liquid Glass theme)

---

## Lisensi

Belum ditentukan. Tambahkan berkas `LICENSE` bila akan dipublikasikan secara terbuka.

---

## Penulis

**Manuel Nicholas (PANDAWA)** — Release 1.0
Repository: https://github.com/nuelheran/Risk-Register
