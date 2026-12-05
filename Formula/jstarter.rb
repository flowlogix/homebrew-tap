# Generated with JReleaser 1.27.0 at 2026-12-05T13:44:12.762348-06:00

class Jstarter < Formula
  desc "Java and Jakarta EE project starter by Flow Logix"
  homepage "https://docs.flowlogix.com/jstarter-cli"
  version "0.6.4"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.4/jstarter-0.6.4-linux-aarch64.zip"
    sha256 "3148e7d0e69647b1437510701721742d6b8e05c1f85d17f724467bd8595646c9"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.4/jstarter-0.6.4-linux-x86_64.zip"
    sha256 "c3fa3ad4ac2f421701cf662703379e306ea9766e457dba0a9f9700cd723714c6"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.4/jstarter-0.6.4-osx-aarch64.zip"
    sha256 "5c73ddd9aa161e10adb32ff0899683a327abaa6f82e84c0b30b3b353459b5350"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/jstarter" => "jstarter"
  end

  test do
    output = shell_output("#{bin}/jstarter --version")
    assert_match "0.6.4", output
  end
end
