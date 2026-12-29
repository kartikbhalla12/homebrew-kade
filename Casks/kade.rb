cask "kade" do
  version "0.7.0"
  sha256 "7c07c0ceeb04b2d7dec2ecda2d700efeaf532dc3306ec6c7a2d81ed9e5fcba9a"

  url "https://github.com/kartikbhalla12/kade/releases/download/v#{version}/Kade-#{version}-apple-silicon.dmg"
  name "Kade"
  desc "Claude-first code editor built on Zed"
  homepage "https://kade.kartikbhalla.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Kade.app"
  binary "#{appdir}/Kade.app/Contents/MacOS/cli", target: "kade"

  # Kade keeps its other data in the same folders as Zed, so removing those would delete Zed's data.
  zap trash: "~/.config/zed-fork"

  caveats <<~EOS
    Kade isn't signed with a paid Apple developer account, so macOS blocks it
    the first time you open it after an install or update. To allow it, go to
    System Settings > Privacy & Security and click Open Anyway.

    If macOS says that Kade is damaged, run:
      xattr -dr com.apple.quarantine #{appdir}/Kade.app
  EOS
end
