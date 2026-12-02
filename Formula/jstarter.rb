# Generated with JReleaser 1.27.0 at 2026-12-01T21:13:23.341002-06:00

class Jstarter < Formula
  desc "Java and Jakarta EE project starter by Flow Logix"
  homepage "https://docs.flowlogix.com/jstarter-cli"
  version "0.6.2"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.2/jstarter-0.6.2-linux-aarch64.zip"
    sha256 "838ba6590b8e81b4483aa876cde5bdbccee07022c06c60d4ecbab1006947034f"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.2/jstarter-0.6.2-linux-x86_64.zip"
    sha256 "00ff5e1ca468a837e7cf3b8987f5cef85d97d05b23398fa96c98c900b6f0bf47"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.2/jstarter-0.6.2-osx-aarch64.zip"
    sha256 "468085492a3aee72ff7d65a59a8f3781c6285e6257d8318359e8c64d9c95e0a7"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/jstarter" => "jstarter"
  end

  test do
    output = shell_output("#{bin}/jstarter --version")
    assert_match "0.6.2", output
  end
end
