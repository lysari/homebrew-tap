class Brewbox < Formula
  desc "Per-project Homebrew package isolation and ephemeral runtime runner"
  homepage "https://github.com/lysari/brewbox"
  version "2.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lysari/brewbox/releases/download/v2.1.0/brewbox_2.1.0_darwin_arm64.tar.gz"
      sha256 "d4fb3a4692a2d4a23ee6a5b4308b3d9f72b83ccc00a74869ebb329a4a9b35bee"
    else
      url "https://github.com/lysari/brewbox/releases/download/v2.1.0/brewbox_2.1.0_darwin_amd64.tar.gz"
      sha256 "80df21a8645df202d24793182f518f4d4631b48f65e7b6477ded18f183660ece"
    end
  end

  def install
    bin.install "brewbox"
    bin.install_symlink "brewbox" => "bbox"
    generate_completions_from_executable(bin/"brewbox", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brewbox --version")
    assert_match version.to_s, shell_output("#{bin}/bbox --version")
  end
end
