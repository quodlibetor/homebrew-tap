cask "s3glob-gui" do
  version "0.5.0"
  sha256 "311376f93f3604dc48c3769531b03259e3edf67f66225ce6297ad698b6976ba1"

  url "https://github.com/quodlibetor/s3glob/releases/download/v#{version}/s3glob-gui-macos.dmg"
  name "s3glob"
  desc "Explore S3 buckets and download objects with glob patterns"
  homepage "https://github.com/quodlibetor/s3glob"

  depends_on macos: :monterey

  app "s3glob.app"
  binary "#{appdir}/s3glob.app/Contents/MacOS/s3glob-gui"

  zap trash: [
    "~/Library/Application Support/s3glob",
    "~/Library/Preferences/io.github.quodlibetor.s3glob.plist",
    "~/Library/Saved Application State/io.github.quodlibetor.s3glob.savedState",
  ]
end
