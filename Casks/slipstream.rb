cask "slipstream" do
  version "1.0.0"
  sha256 "27b6499839b8ea7b09ff1d67872b8045d7dd842cd59cfe42af0bd147a8cdc1e8"

  url "https://github.com/haija/Slipstream/releases/download/v#{version}/Slipstream-#{version}-arm64.dmg"
  name "Slipstream"
  desc "Zero-resize smart Dock auto-hide and smooth Spaces switching"
  homepage "https://haija.github.io/Slipstream/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate
  depends_on maximum_macos: :golden_gate

  app "Slipstream.app"

  uninstall quit: "io.github.haija.Slipstream"

  zap trash: [
    "~/Library/Logs/Slipstream",
    "~/Library/Preferences/io.github.haija.Slipstream.plist",
  ]

  caveats <<~EOS
    Slipstream is ad-hoc signed and not notarized (Apple Silicon, macOS 27, bottom Dock).
    On first launch, allow it in System Settings > Privacy & Security > Open Anyway,
    or clear the quarantine attribute recursively once:
      xattr -dr com.apple.quarantine /Applications/Slipstream.app

    Then enable Slipstream under System Settings > Privacy & Security > Accessibility.
    Because public builds are ad-hoc signed, re-toggle Accessibility after upgrades.
  EOS
end
