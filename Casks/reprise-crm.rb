# Written by the reprise-crm release workflow.
cask "reprise-crm" do
  version "0.5.1"
  sha256 "c665cf5568ed780d1c24e3e4d036a06692a8077123140b79a842d1aa69bdf845"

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
