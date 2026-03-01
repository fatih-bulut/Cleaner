<div align="center">

# 🧹 Proje Temizlik Aracı

### Masaüstündeki Geliştirici Projelerini Tek Tıkla Temizle

[![Windows](https://img.shields.io/badge/Platform-Windows-0078D6?style=for-the-badge&logo=windows)](https://www.microsoft.com/windows)
[![Batch Script](https://img.shields.io/badge/Script-Batch%20%2F%20PowerShell-4EAA25?style=for-the-badge&logo=powershell)](https://docs.microsoft.com/powershell/)
[![Lisans](https://img.shields.io/badge/Lisans-MIT-green?style=for-the-badge)](LICENSE)

**Sürüm:** v1.0.0 &nbsp;|&nbsp; **Yayın Tarihi:** 1 Mart 2026 &nbsp;|&nbsp; **Geliştirici:** [Fatih Bulut](https://github.com/fatih-bulut)

</div>

---

Masaüstündeki tüm geliştirici projelerini tarayarak derleme klasörlerini, bağımlılıkları ve önbellek dosyalarını silen, disk alanı kurtaran basit ama güçlü bir Windows Batch / PowerShell aracı.

## 🎯 Ne İşe Yarar?

Geliştirici olarak bilgisayarında onlarca proje biriktiğinde `node_modules`, `build`, `bin/obj` gibi klasörler **gigabyte'larca** disk alanı kaplar. Bu araç, masaüstündeki **tüm projeleri tek tıkla** tarayarak bu gereksiz dosyaları temizler.

### Desteklenen Teknolojiler

| Teknoloji | Temizlenen Klasörler |
|---|---|
| ⚙️ **C# / .NET** | `bin/`, `obj/` |
| 🐦 **Flutter / Dart** | `build/`, `.dart_tool/` |
| ☕ **Java / Maven / Gradle** | `target/`, `build/` |
| ⚡ **Next.js / Node.js** | `node_modules/`, `.next/` |
| 🐍 **Python** | `__pycache__/`, `venv/`, `.venv/`, `env/`, `.pytest_cache/` |

## 🚀 Kullanım

### Yöntem 1 — Çift Tıkla Çalıştır

`Temizleme.bat` dosyasına **çift tıkla**, onayla, bitsin.

### Yöntem 2 — Yönetici Olarak Çalıştır (Önerilen)

```
Temizleme.bat → Sağ Tık → Yönetici Olarak Çalıştır
```

### Yöntem 3 — PowerShell

```powershell
.\Temizleme.bat
```

## ⚙️ Nasıl Çalışır?

```batch
@echo off
title Proje Temizlik Aracı - Fatih
```

Araç arka planda şu adımları uygular:

1. **Tarama** — `%USERPROFILE%\Desktop` altındaki tüm klasörleri özyinelemeli olarak tarar
2. **Tespit** — Gereksiz derleme ve önbellek klasörlerini tespit eder
3. **Silme** — `Remove-Item -Recurse -Force` ile kalıcı olarak siler
4. **Rapor** — Silinen klasörlerin listesini ekranda gösterir

### Aranan Klasörler

```
bin          → C#/.NET derleme çıktıları
obj          → C#/.NET derleme nesneleri
build        → Flutter/Java derleme çıktıları
.dart_tool   → Flutter/Dart araç önbelleği
target       → Java/Maven/Gradle çıktıları
node_modules → Node.js / npm bağımlılıkları
.next        → Next.js derleme önbelleği
__pycache__  → Python bytecode önbelleği
venv         → Python sanal ortamları
.venv        → Python sanal ortamları (alternatif)
env          → Python sanal ortamları (alternatif)
.pytest_cache→ pytest test önbelleği
```

## 💾 Ne Kadar Yer Açar?

Tipik bir geliştirici masaüstünde:

| Proje Türü | Ortalama Kazanım |
|---|---|
| 10 Node.js projesi | ~2–5 GB |
| 5 Flutter projesi | ~1–3 GB |
| 10 Python projesi | ~500 MB – 2 GB |
| 5 .NET projesi | ~200 MB – 1 GB |
| **Toplam (tahmini)** | **3–10+ GB** |

## ⚠️ Uyarılar

> **Not:** Silme işlemi geri alınamaz. Araç çalıştırılmadan önce önemli verilerinizi yedeklemeniz önerilir.

- Yalnızca **masaüstündeki** projeler taranır
- Yalnızca bilinen **derleme ve önbellek** klasörleri silinir, kaynak kodlarınıza dokunulmaz
- Silinen `node_modules` vb. her zaman `npm install` ile yeniden oluşturulabilir

## 📁 Dosya Yapısı

```
Cleaner/
└── Temizleme.bat    # Ana temizlik betiği
```

## 🗺️ Yol Haritası

- [ ] GUI arayüzü (WinForms / Electron)
- [ ] Temizlik öncesi disk kullanım raporu
- [ ] Seçici temizleme (teknoloji bazlı)
- [ ] Zamanlanmış otomatik temizleme
- [ ] Tüm sürücüleri tarama seçeneği

## 📄 Lisans

MIT License — Özgürce kullanabilir, dağıtabilir ve geliştirebilirsiniz.

## 👨‍💻 Geliştirici

**Fatih Bulut** — Kişisel ihtiyaçtan doğan, tamamen sıfırdan geliştirilen bir araç.

> *"Disk alanı bulunur ama zaman bulunmaz — bu yüzden temizliği otomatize ettim."*

---

<div align="center">
  <sub>🧹 Cleaner v1.0.0 — 1 Mart 2026'da yayınlandı</sub>
</div>
