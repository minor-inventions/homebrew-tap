cask "morse@beta" do
  version "0.4.1-beta.529"
  sha256 "39739092de409e162467458156a15164565fe6ab6dc949cad9513d259cc3d6a0"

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
