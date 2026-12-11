# frozen_string_literal: true

require "json"
require "rubygems/version"

release = JSON.parse($stdin.read)
tag = release.fetch("tag_name")
abort "Expected a stable Morse release" unless tag.match?(/\Av\d+\.\d+\.\d+\z/) &&
                                              release["draft"] == false && release["prerelease"] == false

version = tag.delete_prefix("v")
url = "https://github.com/minor-inventions/morse-releases/releases/download/#{tag}/Morse.dmg"
assets = release.fetch("assets").select { |asset| asset["name"] == "Morse.dmg" }
abort "Expected one published Morse.dmg at #{url}" unless assets.length == 1 &&
                                                          assets.first["browser_download_url"] == url

checksum = assets.first["digest"].to_s[/\Asha256:([a-f0-9]{64})\z/, 1]
abort "Morse.dmg has no SHA-256 digest" unless checksum

cask = File.expand_path("../Casks/morse.rb", __dir__)
source = File.read(cask)
version_line = /^  version "(\d+\.\d+\.\d+)"$/
checksum_line = /^  sha256 "([a-f0-9]{64})"$/
current_version = source[version_line, 1]
current_checksum = source[checksum_line, 1]
abort "Expected a pinned version and SHA-256 in #{cask}" unless current_version && current_checksum

case Gem::Version.new(version) <=> Gem::Version.new(current_version)
when -1
  abort "Refusing to downgrade Morse from #{current_version} to #{version}"
when 0
  abort "Morse #{version} changed its DMG checksum without a new version" unless checksum == current_checksum

  puts "Morse #{version} is already current"
when 1
  updated = source.sub(version_line, %(  version "#{version}"))
  File.write(cask, updated.sub(checksum_line, %(  sha256 "#{checksum}")))
  puts "Updated Morse from #{current_version} to #{version}"
end
