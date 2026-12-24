cask "ember" do
  version "1.0.3"
  sha256 "14503ba538d7ea0f608527900a5797b5c5243f5b1ce83ced3afa12f0306ddd7a"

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
