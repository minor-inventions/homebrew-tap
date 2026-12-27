cask "morse@beta" do
  version "0.4.1-beta.524"
  sha256 "2e67d61dcbf302f6f1951293cfa684e735de336acec9450667e7ee4be5a411fd"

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
