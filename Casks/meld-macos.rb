cask "meld-macos" do
  release_tag = "v3.24.1"

  version "3.24.1,12"
  sha256 "fd4067e24d2a51f5b86dd0f7ff727eaee975934ffd9728d52049d916c8068821"

  url "https://github.com/ringawho/homebrew-meld/releases/download/#{release_tag}/Meld-#{version.csv.first}+#{version.csv.second}_arm64.dmg"
  name "Meld for macOS"
  desc "Visual diff and merge tool with native styling and input-method fixes"
  homepage "https://github.com/ringawho/homebrew-meld"

  livecheck do
    skip "Cask is updated by the release workflow"
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Meld.app"
  command_wrapper "meld",
                  executable: "#{appdir}/Meld.app/Contents/MacOS/Meld"

  zap trash: [
    "~/.local/share/meld",
    "~/Library/Application Support/org.gnome.Meld",
    "~/Library/Caches/org.gnome.Meld",
    "~/Library/Preferences/org.gnome.Meld.plist",
    "~/Library/Saved Application State/org.gnome.Meld.savedState",
  ]

  caveats do
    <<~EOS
      This build is unsigned. If macOS prevents Meld from opening, run:
        xattr -r -d com.apple.quarantine /Applications/Meld.app
    EOS
  end
end
