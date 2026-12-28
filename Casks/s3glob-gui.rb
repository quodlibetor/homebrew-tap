cask "s3glob-gui" do
  os macos: "macos.dmg", linux: "linux-x86_64.AppImage"

  version "0.5.0"
  sha256 arm:          "311376f93f3604dc48c3769531b03259e3edf67f66225ce6297ad698b6976ba1",
         intel:        "311376f93f3604dc48c3769531b03259e3edf67f66225ce6297ad698b6976ba1",
         x86_64_linux: "e8185baeda689bad18639f2e6921141a307f145a5c628e0fce60489cc1a7d11a"

  on_macos do
    depends_on macos: :monterey

    app "s3glob.app"
    binary "#{appdir}/s3glob.app/Contents/MacOS/s3glob-gui"

    zap trash: [
      "~/Library/Application Support/s3glob",
      "~/Library/Preferences/io.github.quodlibetor.s3glob.plist",
      "~/Library/Saved Application State/io.github.quodlibetor.s3glob.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "s3glob-gui-linux-x86_64.AppImage", target: "s3glob.AppImage"
    binary "s3glob-gui-linux-x86_64.AppImage", target: "s3glob-gui"

    zap trash: "~/.local/state/s3glob"
  end

  url "https://github.com/quodlibetor/s3glob/releases/download/v#{version}/s3glob-gui-#{os}"
  name "s3glob"
  desc "Explore S3 buckets and download objects with glob patterns"
  homepage "https://github.com/quodlibetor/s3glob"
end
