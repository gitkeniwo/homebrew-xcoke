cask "xcoke" do
  version "0.1.0"
  sha256 "f681dc10edf1ba9244973e8543bfcabcbe23c9d519e8e8c05b479f0872b4e33b"

  url "https://github.com/gitkeniwo/homebrew-xcoke/releases/download/v#{version}/xcoke-#{version}.zip"
  name "xcoke"
  desc "Keeps free-account sideloaded iOS apps from expiring"
  homepage "https://github.com/gitkeniwo/homebrew-xcoke"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "xcoke.app"

  uninstall quit: "com.gitkeniwo.xcoke"

  zap trash: "~/Library/Preferences/com.gitkeniwo.xcoke.plist"

  caveats <<~EOS
    xcoke is not notarized: it has no Apple Developer ID. macOS blocks the
    first open of every new version. To open it:

      1. Open xcoke once and dismiss the warning.
      2. Open System Settings > Privacy & Security.
      3. Click "Open Anyway" next to the xcoke message, then confirm.

    Background checks need the command-line tool:
      brew install gitkeniwo/xcoke/xcoke
    Then turn them on in xcoke's Settings.
  EOS
end
