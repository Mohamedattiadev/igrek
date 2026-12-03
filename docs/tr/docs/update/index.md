# Güncelleme ve kaldırma

Masaüstü uygulaması açılırken ve günde bir kez yeni sürüme bakar, sen onaylayınca kurar. Terminalden kurduysan kurulum komutunu yeniden çalıştır, sonra `igrek`'i durdurup (Ctrl+C) yeniden başlat: açık olan eski sürümle çalışmaya devam eder.

Kaldırmak için uygulamayı kaldır (ya da AppImage'ı sil), verisini `~/.igrek`, çalışma ortamını `~/.local/share/igrek-runtime` (Windows: `%LOCALAPPDATA%\igrek-runtime`) içinden sil. Terminalden kurduysan çalışma ortamı yerine `~/.local/share/igrek-app` ve `~/.local/bin/igrek`'i sil (Windows: `%LOCALAPPDATA%\igrek-app` ve `%LOCALAPPDATA%\igrek-bin`). Komut, Bun yoksa onu da `~/.bun` içine kurdu; başka bir şey kullanmıyorsa onu da silebilirsin. Güvenlik açıkları: [SECURITY.md](https://github.com/Mohamedattiadev/igrek/blob/main/SECURITY.md).
