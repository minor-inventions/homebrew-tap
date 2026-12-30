cask "morse@beta" do
  version "0.4.1-beta.673"
  sha256 "7e7e374d8c406042060b3d722ff2026ad7f2f56429962b670ab702ec7bb0aef8"

  url "https://github.com/minor-inventions/morse-releases/releases/download/v#{version}/Morse.dmg"
  name "Morse Beta"
  desc "Local dictation for macOS"
  homepage "https://github.com/minor-inventions/morse-releases"

  auto_updates true
  conflicts_with cask: "morse"
  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Morse.app"
end
