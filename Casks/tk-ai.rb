cask "tk-ai" do
  version "1.1.1"

  on_intel do
    url "https://github.com/Toru-Kado/hybrid-ai-platform/releases/download/v#{version}/TK-AI-#{version}.dmg"
    sha256 "77c4227edfb3272264d55cedf36b45dfb25100fc2635bfbe22e107e24de511d5"
  end

  on_arm do
    url "https://github.com/Toru-Kado/hybrid-ai-platform/releases/download/v#{version}/TK-AI-#{version}-arm64.dmg"
    sha256 "20b08872e9fa8490edc33bd4d055107509d288fa2f2a7f560a2521d8e861ec62"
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
