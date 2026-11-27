cask "app-monitor" do
  version "1.1.1"
  sha256 "08dcef50502c9f26096e01bf11aaf38c84ef312c44e7fd2a82e4bd326fd1fc46"

  url "https://github.com/christianalexandre/app-monitor/releases/download/desktop-#{version}/app-monitor-#{version}-macos-arm64.dmg"
  name "App Monitor"
  desc "Network monitor and debug toolkit for mobile apps"
  homepage "https://github.com/christianalexandre/app-monitor"

  livecheck do
    url "https://github.com/christianalexandre/app-monitor"
    regex(/^desktop-(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on :macos

  app "App Monitor.app"

  zap trash: "~/Library/Application Support/io.github.christianalexandre.appmonitor.desktop"

  caveats <<~EOS
    App Monitor is not notarized by Apple. On its first launch, open
    System Settings > Privacy & Security and click "Open Anyway".
  EOS
end
