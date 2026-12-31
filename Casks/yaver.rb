cask "yaver" do
  version "0.1.2"
  sha256 "b12e49e56f20c16fe46aa13ce542173f236511bf269419cf3ff049470f579f25"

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
