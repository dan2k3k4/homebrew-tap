# Written by the reprise-crm release workflow.
cask "reprise-crm" do
  version "0.5.2"
  sha256 "efbca4ab6706958ce07fde393dc8f019d5c654f0e0f0df4d5a5323eaaeb4b7d0"

  url "https://github.com/dan2k3k4/reprise-crm/releases/download/v#{version}/reprise_#{version}_macos.zip"
  name "Reprise"
  desc "Follow up with the people you meet. Drafts in your voice with your own AI tool."
  homepage "https://github.com/dan2k3k4/reprise-crm"

  depends_on macos: :ventura
  auto_updates true # the app updates itself; brew upgrade --greedy still works

  app "Reprise.app"
  binary "#{appdir}/Reprise.app/Contents/MacOS/reprise"

  # not notarized yet, so macOS would refuse to open it
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Reprise.app"]
  end

  zap trash: "~/Library/Application Support/reprise-crm"
end
