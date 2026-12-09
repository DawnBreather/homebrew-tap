# This file is written OUTSIDE GoReleaser's run: `HOMEBREW_TAP_TOKEN` is unset on DawnBreather/tmux-hub,
# so a release takes its --skip=homebrew branch and cannot push here, and a release bumps only the
# `version` line and the four `sha256` lines below. Its `postflight_steps` block is NOT what GoReleaser
# writes: `.goreleaser.yaml`'s `hooks.post.install` still holds the deprecated `postflight` form, so
# setting that token would generate this file again with the block current Homebrew warns about.
#
# v0.3.0 was published from the development tree rather than by the workflow, so its four checksums come
# from `sha256sum` over the very archives that were uploaded, matched to their URL by platform rather than
# by position — a hash pasted into the wrong one of four blocks fails as `checksum mismatch` and names
# none of them.
cask "tmux-hub" do
  version "0.5.151"

  on_macos do
    on_intel do
      sha256 "19518555ba7f83e27ee7b47b8c97a214985f787770b0877179e81a087304a984"
      url "https://github.com/DawnBreather/tmux-hub/releases/download/v#{version}/tmux-hub_#{version}_macos_amd64.tar.gz"
    end
    on_arm do
      sha256 "9736cc8a1fa646a3fcfb712dfb8af0ed90f32b096d055ff358a3ec15a944262e"
      url "https://github.com/DawnBreather/tmux-hub/releases/download/v#{version}/tmux-hub_#{version}_macos_arm64.tar.gz"
    end

    # The binaries are not notarised: clear the quarantine macOS put on the download.
    postflight_steps do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/tmux-hub"]
    end
  end

  on_linux do
    on_intel do
      sha256 "35d8a4d44bc84a5aa43a3f2c2b10ec2c250dd7a4351c6cf577d990370f1ba719"
      url "https://github.com/DawnBreather/tmux-hub/releases/download/v#{version}/tmux-hub_#{version}_linux_amd64.tar.gz"
    end
    on_arm do
      sha256 "8b77f936ce4f61740007a3a506c276c08e674080cc986dcdd4200bd31ba199a3"
      url "https://github.com/DawnBreather/tmux-hub/releases/download/v#{version}/tmux-hub_#{version}_linux_arm64.tar.gz"
    end
  end

  name "tmux-hub"
  desc "A control panel over local and remote tmux servers, built for many Claude Code sessions at once"
  homepage "https://github.com/DawnBreather/tmux-hub"

  livecheck do
    skip "Auto-generated on release."
  end
  depends_on formula: [
      "tmux",
    ]

  binary "tmux-hub"
end
