cask "app-monitor" do
  version "1.0.0"
  sha256 "d33008f2b5b65b74f779bc89cd1671f37453f32c889dc68f3e7e77779fdedcf1"

  url "https://github.com/christianalexandre/app-monitor/releases/download/#{version}/app-monitor-#{version}-macos-arm64.dmg",
      verified: "github.com/christianalexandre/app-monitor/"
  name "App Monitor"
  desc "Network monitor and debug toolkit for mobile apps"
  homepage "https://github.com/christianalexandre/app-monitor"

  livecheck do
    url :url
    strategy :github_latest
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
