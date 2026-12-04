cask "trot" do
  version "1.0"
  sha256 "51f6852ccc04cdf85ba5c4cc74583dfac17371552ff6079e833ee185c4c48957"

  url "https://github.com/arisommer/trot/releases/download/v#{version}/Trot.zip"
  name "Trot"
  desc "Menu bar power meter with a runner that speeds up as power use rises"
  homepage "https://trotbar.vercel.app/"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Trot.app"

  # Trot is ad-hoc signed, not notarized by Apple, so macOS won't open it while it carries
  # the download quarantine flag. Clear that flag on Trot.app only; nothing else is touched.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "Trot.app"], chdir: "{{appdir}}"
  end

  uninstall quit: "local.trot.walker"

  caveats <<~EOS
    Trot's runner appears next to your clock. Turn on "Start at Login" from its menu
    if you want it there after a restart.
  EOS
end
