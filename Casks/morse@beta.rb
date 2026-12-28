cask "morse@beta" do
  version "0.4.1-beta.624"
  sha256 "f397d75677474af159bdcc4aab46d0d6aa77d2f9c1139caaf7135f803c368af9"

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
