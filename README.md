# Risk Register — Enterprise Risk Management

A comprehensive **Enterprise Risk Management (Risk Register)** system built on **Oracle APEX**. It lets organizations identify, assess, and monitor risks across every unit — capturing inherent, residual, and expected risk on a likelihood × impact matrix, visualizing exposure through interactive heatmaps, and giving risk officers a full workflow to review, approve, and track mitigation behind role-based access control.

The app ships as an installable **Progressive Web App (PWA)** with a custom **liquid-glass** UI theme and push-notification support.

## ⚠️ Disclaimer

This repository is a **portfolio / demo project** created solely to showcase my work. It is **not** the system used in production at the company where I currently work.

To protect confidentiality, this version has been **substantially rebuilt and differs significantly from the original**:

- All company branding, names, logos, internal URLs, and email addresses have been removed or replaced with placeholders.
- The application has been re-themed, re-worded, and restructured for public presentation.
- **All data in this app is entirely fictional** — the risks, incidents, KPIs, master data, and users are made-up sample data generated purely for demonstration. No real records, real people, or any confidential company information are included.

Nothing in this project reveals, reflects, or relies on any proprietary or confidential material belonging to my employer.

## 🔗 Live Demo

**https://oracleapex.com/ords/r/manuelportofolio/prithadevi101/login**

### Demo accounts

To explore the full risk-management workflow across different roles, use any of the demo credentials below:

| Role | Username | Password |
|---|---|---|
| Admin (Risk Management) | `admin@email.com` | `lUaTdNaz` |
| Department User | `risk.champion@email.com` | `UhPnZLRs` |
| Department Supervisor | `supervisor@email.com` | `YbvZfRWU` |
| Department Unit Head | `unit.head@email.com` | `meQjDaCf` |

> ⚠️ These are shared demo credentials for portfolio/evaluation purposes only. Please don't change the passwords or delete other people's demo data.

## ✨ Features

- **Risk Register** — record and manage risks with dedicated Admin, Unit Head, Supervisor, and Non-Admin views.
- **Risk Assessment** — score Inherent, Residual, and Expected Risk on a Likelihood × Impact matrix.
- **Risk Heatmap** — interactive heatmap matrices by department, unit, division, and organization-wide.
- **Risk Library** — reusable catalog of standard risks.
- **KPI management** — create and review department KPIs with revision history.
- **Incident reporting** — guided incident report form and consolidated listings.
- **Master data** — manage Company, Directorate, Division, Department, Unit, categories, guidance, status, likelihood, and impact.
- **Data load / upload** — import risks and risk owner lists from Excel templates, with downloadable templates.
- **Approval workflow** — built-in risk register approval process (`approval_risk_register`).
- **Reporting & email reporting** — activity, risk profile, and `APEX_MAIL` notifications.
- **Role-based access control** — APEX ACL roles (Administrator / Risk Management / Unit Head / Supervisor / Contributor / Reader).
- **PWA-ready** — installable with custom app icons and push notifications.
- **Custom liquid-glass UI** — modern frosted-glass design on APEX's Universal Theme.

## 🛠 Tech Stack

- **Oracle APEX 24.1+** (Application Express) — developed on release 26.1.1
- **Oracle Database** (tables, triggers, sequences, views, packages)
- **PL/SQL** for business logic and workflow
- **Universal Theme (Theme 42)** with a custom **liquid-glass** CSS/JS theme
- Plugins: Heatmap Report (orclking), Colorful Inline Popup, jQuery Clockpicker & Timepicker

## 🗺 Main Pages

| Page | Purpose |
|---|---|
| 87 | Login page |
| 1 | Admin home / dashboard |
| 2 | Risk Register (interactive grid) |
| 3 | Risk Register edit |
| 12 | Risk Assessment (likelihood × impact) |
| 16 | Risk Library |
| 17 | Master Data |
| 22 / 33 | Incident Report (list + form) |
| 23 / 30 / 39 | Risk Heatmaps (all-dept, department, unit) |
| 24 | Reporting |
| 25 | Risk Register (Admin) |
| 42 | Risk Review |
| 65 | Document Management System |
| 91 / 96 | Risk owner list upload · download data-load template |
| 64 / 70 | Forgot Password · Reset Password |

## 📄 License

This project is provided for portfolio and demonstration purposes.

---

Built by **Manuel Nicholas** · [Live Demo](https://oracleapex.com/ords/r/manuelportofolio/prithadevi101/login)
