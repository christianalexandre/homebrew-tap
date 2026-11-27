cask "app-monitor" do
  version "1.1.0"
  sha256 "cdba2f300d1b0c44b4ecb778a3a2d8a1c318c6976cce26dc7615cb04701cfcff"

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
