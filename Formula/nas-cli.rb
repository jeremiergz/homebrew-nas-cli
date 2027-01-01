class NasCli < Formula
  version "v27.01.0"
  desc "CLI application for managing my NAS."
  homepage "https://github.com/jeremiergz/nas-cli"
  head "https://github.com/jeremiergz/nas-cli.git"
  license "Apache-2.0"
  conflicts_with "nas-cli"

  if Hardware::CPU.intel?
    url "https://github.com/jeremiergz/nas-cli/releases/download/#{version}/nas-cli-darwin-amd64"
    sha256 "c05059f4022a43f33034335c6f6604177a5c12d2a0754d3fb5941469cb2fdcb2"
  end
  if Hardware::CPU.arm?
    url "https://github.com/jeremiergz/nas-cli/releases/download/#{version}/nas-cli-darwin-arm64"
    sha256 "10f5ef8dcffa06957da329342a39798aee29c5f073d3802265a0045f5e8c27f9"
  end

  def install
    if Hardware::CPU.intel?
      bin.install "nas-cli-darwin-amd64" => "nas"
    end
    if Hardware::CPU.arm?
      bin.install "nas-cli-darwin-arm64" => "nas"
    end
  end

  test do
    system "#{bin}/nas version"
  end
end
