cask "ember" do
  version "1.0.1"
  sha256 "c22e6fb3432030aca4a30dab82891274c4b7711004c6106eb0ed77caeca32a6e"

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
