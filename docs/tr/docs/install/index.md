# Kurulum

## Masaüstü uygulaması

Bilgisayarına uygun paketi [son sürümden](https://github.com/Mohamedattiadev/igrek/releases/latest) indir: Windows için `.msi`, macOS için `.dmg` (Apple işlemci için `aarch64`, Intel için `x64`), Linux için `AppImage` ya da `.deb`. Her biri yaklaşık 17 MB (AppImage kendi WebKit'ini taşıdığı için daha büyük).

> Uygulama ilk açılışta Igrek'in sunucusunu çalıştıran Bun'ı indirir: Bun'ın resmî sürümü (yaklaşık 35 MB), Bun'ın yayımladığı SHA-256 ile doğrulanarak, bir kez. Yükleme ekranı ne kadar indiğini gösterir. İnternet yalnızca ilk seferde gerekir.

Paketler ücretli bir sertifikayla imzalanmadığı için sistem bir kez sorar:

- **Windows:** "Windows bilgisayarınızı korudu" çıkar. *Ek bilgi*'ye, sonra *Yine de çalıştır*'a tıkla.
- **macOS:** "Igrek açılamıyor" çıkar. Kapat, Sistem Ayarları > Gizlilik ve Güvenlik'i aç, aşağı kaydırıp *Yine de Aç*'a tıkla.
- **Linux (AppImage):** çalıştırılabilir yap (`chmod +x Igrek_*.AppImage`), sonra aç. Bazı sistemlerde önce `libfuse2` gerekir.

Claude Code ya da Codex içinde değildir: Igrek ilk açılışta onlara bakar, istersen tek tıkla kurar. Bir kez giriş yapman yeter.

## Terminalden

Linux ve macOS:

```
curl -fsSL https://raw.githubusercontent.com/Mohamedattiadev/igrek/main/scripts/install.sh | sh
```

Windows (PowerShell). Önce Git for Windows'u kur; Claude Code onun bash'ini kullanır.

```
irm https://raw.githubusercontent.com/Mohamedattiadev/igrek/main/scripts/install.ps1 | iex
```

Sonra `igrek` ile başlat ve `http://localhost:7777` adresini aç. Kurulum komutunu yeniden çalıştırmak günceller.
