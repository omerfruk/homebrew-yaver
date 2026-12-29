# Yaver için Homebrew deposu

[Yaver](https://github.com/omerfruk/yaver), Mac'lerine telefonundan ve öbür
Mac'lerinden kendi Tailscale ağın üzerinden bağlanmanı sağlayan menü çubuğu
uygulamasıdır.

```sh
brew install --cask omerfruk/yaver/yaver
```

- macOS 14 ya da yenisi gerekir.
- Yaver Apple'ın onayından (notarization) geçmez. macOS böyle uygulamaların ilk
  açılışını engeller; bu kurulum engeli kaldırır (`com.apple.quarantine`
  işaretini siler). İndirilen dosyanın özeti (sha256) kurulumdan önce denetlenir.
- Yaver kendini günceller: **Ayarlar > Hakkında > Denetle ve Güncelle**.
- Kaldırmak için `brew uninstall --cask yaver`. Ayarları ve kayıtları da silmek
  için `brew uninstall --zap --cask yaver`; `~/Downloads/Yaver` klasörüne
  dokunulmaz.

Sorunlar ve sorular için [asıl depoya](https://github.com/omerfruk/yaver/issues) yaz.
