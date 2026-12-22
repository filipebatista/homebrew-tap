# Updated by the release workflow of github.com/filipebatista/videosmith.
cask "videosmith" do
  version "1.2.0"
  sha256 "d9e4df262c4435c1fec203e21eb5aed713c39850f95c4aed6303609cdf58bdc1"

  url "https://github.com/filipebatista/videosmith/releases/download/v#{version}/Videosmith-#{version}.dmg"
  name "Videosmith"
  desc "Turns videos into compact MP4 files"
  homepage "https://github.com/filipebatista/videosmith"

  depends_on macos: :monterey

  app "Videosmith.app"
  binary "#{appdir}/Videosmith.app/Contents/Resources/videosmith"

  zap trash: [
    "~/Library/Preferences/com.filipebaptista.videosmith.plist",
    "~/Library/Saved Application State/com.filipebaptista.videosmith.savedState",
  ]

  caveats <<~EOS
    Videosmith isn't notarized by Apple, so macOS blocks the first launch.
    Open Videosmith once, then go to System Settings → Privacy & Security and click
    "Open Anyway" next to the Videosmith message. Do this before using the
    `videosmith` command.

    The app includes ffmpeg, which is under the GNU GPL version 3 or later.
  EOS
end
