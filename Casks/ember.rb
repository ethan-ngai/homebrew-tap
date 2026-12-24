cask "ember" do
  version "1.0"
  sha256 "eb69cad90f74c1fca64682bf01a53ea1b907fa9646cc5ebfbdebfd7036137b2a"

  url "https://github.com/ethan-ngai/ember/releases/download/v#{version}/Ember.dmg"
  name "Ember"
  desc "Dims the built-in keyboard backlight below the system minimum"
  homepage "https://github.com/ethan-ngai/ember"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Ember.app"

  uninstall quit: "com.ethanngai.ember"

  zap trash: [
    "~/Library/Caches/com.ethanngai.ember",
    "~/Library/HTTPStorages/com.ethanngai.ember",
    "~/Library/Preferences/com.ethanngai.ember.plist",
  ]
end
