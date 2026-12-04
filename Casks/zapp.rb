cask "zapp" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "07fe369e1029e5660f52e5be58be4f69af5ac8f4565e8d53dc95f2ec2bab49cb",
         intel: "af29a5fb1c231cb63043397eae14e752ee7d511071db259de065589f72c5b526"

  url "https://github.com/usezapp/homebrew-tap/releases/download/v#{version}/Zapp_#{version}_#{arch}.dmg"
  name "Zapp"
  desc "Bug reports with screen recordings and diagnostic logs"
  homepage "https://usezapp.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Zapp.app"

  zap trash: [
    "~/Library/Application Support/com.zapp.desktop",
    "~/Library/Caches/com.zapp.desktop",
    "~/Library/WebKit/com.zapp.desktop",
  ]

  caveats <<~EOS
    Zapp is not notarized yet. If macOS says it cannot be opened, run:
      xattr -dr com.apple.quarantine "#{appdir}/Zapp.app"
  EOS
end
