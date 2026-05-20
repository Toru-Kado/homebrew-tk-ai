cask "tk-ai" do
  version "1.1.0"

  on_intel do
    url "https://github.com/Toru-Kado/hybrid-ai-platform/releases/download/v#{version}/TK-AI-#{version}.dmg"
    sha256 "d40a7a493038135176e4f28cdd224724b063b76601f2b4d8f2f8be60d47e8080"
  end

  on_arm do
    url "https://github.com/Toru-Kado/hybrid-ai-platform/releases/download/v#{version}/TK-AI-#{version}-arm64.dmg"
    sha256 "e75e94bcbb74db7f2468937e19353ff8a0228ee8045c46aae098ec799f23bdce"
  end

  name "TK-AI"
  desc "Local-first AI assistant desktop app powered by AWS Bedrock"
  homepage "https://github.com/Toru-Kado/hybrid-ai-platform"

  app "TK-AI.app"

  postflight do
    # Clear quarantine flag for unsigned builds
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/TK-AI.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/TK-AI",
    "~/Library/Preferences/com.torukado.hybridai.plist",
    "~/.config/tk-ai",
  ]
end
