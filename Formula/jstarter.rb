# Generated with JReleaser 1.27.0 at 2026-11-29T00:21:15.899953-06:00

class Jstarter < Formula
  desc "Java and Jakarta EE project starter by Flow Logix"
  homepage "https://docs.flowlogix.com/jstarter-cli"
  version "0.5.8"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://dl.flowlogix.com/releases/jstarter/0.5.8/jstarter-0.5.8-linux-aarch64.zip"
    sha256 "6c5545162004e166d52f4b38402de8a020154d68a2418d0934fabd3ab2e4d52c"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://dl.flowlogix.com/releases/jstarter/0.5.8/jstarter-0.5.8-linux-x86_64.zip"
    sha256 "debed6ff3a221a88e071c2d2b7d72d8185819e3555d38b54f36b7eb015b690ee"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://dl.flowlogix.com/releases/jstarter/0.5.8/jstarter-0.5.8-osx-aarch64.zip"
    sha256 "a50b8b5d91b37ac7dc471e3bd44f7aac00a34d0788011b63a67f6785787694c5"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/jstarter" => "jstarter"
  end

  test do
    output = shell_output("#{bin}/jstarter --version")
    assert_match "0.5.8", output
  end
end
