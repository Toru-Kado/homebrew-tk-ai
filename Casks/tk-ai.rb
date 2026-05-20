cask "tk-ai" do
  version "1.1.0"

  on_intel do
    url "https://github.com/Toru-Kado/hybrid-ai-platform/releases/download/v#{version}/TK-AI-#{version}.dmg"
    sha256 "e53ad0bbeac87c4a8af9581b90a23c995693aa2f29b16b0c89835a8fa2557916"
  end

  on_arm do
    url "https://github.com/Toru-Kado/hybrid-ai-platform/releases/download/v#{version}/TK-AI-#{version}-arm64.dmg"
    sha256 "05db6d1a00875ccc6983c6a9446cf6f48f30921855db59597982a1b4135f2127"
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
