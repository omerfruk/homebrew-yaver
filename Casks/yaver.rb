cask "yaver" do
  version "0.1.1"
  sha256 "d7dd63590b47df4b172efdc74f031cb6d12abfef7d6685e0770d8d85e00c8856"

  url "https://github.com/omerfruk/yaver/releases/download/v#{version}/Yaver-#{version}.dmg"
  name "Yaver"
  desc "Reach your own Macs from your phone over your Tailscale network"
  homepage "https://github.com/omerfruk/yaver"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Yaver.app"

  # Paket Apple'ın onayından (notarization) geçmez; işaret kalırsa macOS ilk açılışı engeller.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Yaver.app"]
  end

  # Yaver kapanırken Tailscale'de açtığı kapıyı da kapatır.
  uninstall quit: "com.omerfruk.yaver"

  # ~/Downloads/Yaver silinmez: içinde telefondan gelen dosyalar durur.
  zap trash: [
    "~/Library/Application Support/Yaver",
    "~/Library/Logs/Yaver",
    "~/Library/Preferences/com.omerfruk.yaver.plist",
  ]
end
