# Written by the reprise-crm release workflow.
cask "reprise-crm" do
  version "0.5.0"
  sha256 "0dc4256fdd03ea18722ec7df5f7aafa11c566ac517d4901f62f6adde819a7c03"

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
