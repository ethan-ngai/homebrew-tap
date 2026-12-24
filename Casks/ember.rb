cask "ember" do
  version "1.0.2"
  sha256 "179ef13a1ba70b84d777fdcf277c4ef6cdb9db661ac5c8895f719390d179d85b"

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
