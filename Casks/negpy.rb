cask "negpy" do
  version "0.72.0"
  sha256 arm:   "bed87baafed4293e89d8cdb1b99ac7a8b0b67c004a144e098d4a280936307037",
         intel: "918f37f4b4b954fb8771758567e622cbcbca73b01922d5d65ab283adc45fbe60"

  arch arm: "arm64", intel: "918f37f4b4b954fb8771758567e622cbcbca73b01922d5d65ab283adc45fbe60"

  url "https://github.com/marcinz606/NegPy/releases/download/#{version}/NegPy-#{version}-macOS-#{arch}.dmg"
  name "NegPy"
  desc "Film-negative processing app"
  homepage "https://github.com/marcinz606/NegPy"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates false
  depends_on macos: ">= :ventura"

  app "NegPy.app"

  postflight do
    system_command "/usr/bin/xattr",
                    args: ["-cr", "#{appdir}/NegPy.app"],
                    sudo: false
  end

  zap trash: [
    "~/Library/Application Support/NegPy",
    "~/Library/Preferences/com.negpy.NegPy.plist",
    "~/Library/Saved Application State/com.negpy.NegPy.savedState",
  ]
end
