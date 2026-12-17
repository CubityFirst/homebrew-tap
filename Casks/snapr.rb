cask "snapr" do
  version "0.3.9"
  sha256 "821d5d216a5b84d17ab9443528180791ba3b5ffa6ff398a0758605a114fe53bc"

  url "https://github.com/CubityFirst/snapr/releases/download/v#{version}/snapr-macos-aarch64.dmg"
  name "snapr"
  desc "Region screenshot and screen recording tool"
  homepage "https://github.com/CubityFirst/snapr"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "snapr.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/snapr.app"]
  end

  zap trash: "~/Library/Application Support/snapr"
end
