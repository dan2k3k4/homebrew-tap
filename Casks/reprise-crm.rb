# Written by the reprise-crm release workflow.
cask "reprise-crm" do
  version "0.4.0"
  sha256 "6b56a36f49848099688ffdea91886130430ff6f293779117dbe5dc13756d7f48"

  url "https://github.com/dan2k3k4/reprise-crm/releases/download/v#{version}/reprise_#{version}_macos.zip"
  name "Reprise"
  desc "Follow up with the people you meet. Drafts in your voice with your own AI tool."
  homepage "https://github.com/dan2k3k4/reprise-crm"

  depends_on macos: ">= :ventura"
  auto_updates true # the app updates itself; brew upgrade --greedy still works

  app "Reprise.app"
  binary "#{appdir}/Reprise.app/Contents/MacOS/reprise"

  # not notarized yet, so macOS would refuse to open it
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Reprise.app"]
  end

  zap trash: "~/Library/Application Support/reprise-crm"
end
