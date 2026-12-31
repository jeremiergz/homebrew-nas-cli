class NasCli < Formula
  version "v26.12.7"
  desc "CLI application for managing my NAS."
  homepage "https://github.com/jeremiergz/nas-cli"
  head "https://github.com/jeremiergz/nas-cli.git"
  license "Apache-2.0"
  conflicts_with "nas-cli"

  if Hardware::CPU.intel?
    url "https://github.com/jeremiergz/nas-cli/releases/download/#{version}/nas-cli-darwin-amd64"
    sha256 "5559e7a2060a5ae9e9c13bcbbd06d062e71dc8e67400b1653c9f5fc2182eac9c"
  end
  if Hardware::CPU.arm?
    url "https://github.com/jeremiergz/nas-cli/releases/download/#{version}/nas-cli-darwin-arm64"
    sha256 "07fd29399b5ef727c467d77b68946c011254c3b0f6f722423f38a1573b175160"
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
