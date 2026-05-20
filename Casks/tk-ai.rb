cask "tk-ai" do
  version "1.1.0"

  on_intel do
    url "https://github.com/Toru-Kado/hybrid-ai-platform/releases/download/v#{version}/TK-AI-#{version}.dmg"
    sha256 "729f05ffa8e0ec7996e89ed8b89d4d888cbc0f23793f2a3b29fc5523f4191043"
  end

  on_arm do
    url "https://github.com/Toru-Kado/hybrid-ai-platform/releases/download/v#{version}/TK-AI-#{version}-arm64.dmg"
    sha256 "0a851a147be347aa94c9b300bfe06f459ea461bf655c5d4c5c9f684330303cfe"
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
