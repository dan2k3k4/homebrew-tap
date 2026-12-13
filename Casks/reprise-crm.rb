# Written by the reprise-crm release workflow.
cask "reprise-crm" do
  version "0.5.5"
  sha256 "2efbf9d1edbb0e00f992f2b793ec101f0d8c13932033e3c9568548d487e60e66"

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
