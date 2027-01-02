class NasCli < Formula
  version "v27.01.1"
  desc "CLI application for managing my NAS."
  homepage "https://github.com/jeremiergz/nas-cli"
  head "https://github.com/jeremiergz/nas-cli.git"
  license "Apache-2.0"
  conflicts_with "nas-cli"

  if Hardware::CPU.intel?
    url "https://github.com/jeremiergz/nas-cli/releases/download/#{version}/nas-cli-darwin-amd64"
    sha256 "5edcf5faa64b503a3fface2c1b2f75df9f4f502dd135961691ea44f645e75c64"
  end
  if Hardware::CPU.arm?
    url "https://github.com/jeremiergz/nas-cli/releases/download/#{version}/nas-cli-darwin-arm64"
    sha256 "7ded0f2ba8b52d4e8403c5b06442cea7a259f7320dff17879cf072b7582bda92"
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
