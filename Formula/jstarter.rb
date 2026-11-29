# Generated with JReleaser 1.27.0 at 2026-11-29T14:33:50.773727-06:00

class Jstarter < Formula
  desc "Java and Jakarta EE project starter by Flow Logix"
  homepage "https://docs.flowlogix.com/jstarter-cli"
  version "0.6.0"
  license "Apache-2.0"

  if OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.0/jstarter-0.6.0-linux-aarch64.zip"
    sha256 "bb7444eeccf035a0f19f1e91a9c25f8ebe5558fcec601e8413870a455f24de2b"
  end
  if OS.linux? && Hardware::CPU.intel?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.0/jstarter-0.6.0-linux-x86_64.zip"
    sha256 "d04aead22030801653c64c82f6caa93b1ac28e96b3bdfc369b6562fb21ca77e9"
  end
  if OS.mac? && Hardware::CPU.arm?
    url "https://dl.flowlogix.com/releases/jstarter/0.6.0/jstarter-0.6.0-osx-aarch64.zip"
    sha256 "6224d649e48bf7d00c6f123c8c0b6bb73beaf374349462c1dda8a455572725c0"
  end


  def install
    libexec.install Dir["*"]
    bin.install_symlink "#{libexec}/bin/jstarter" => "jstarter"
  end

  test do
    output = shell_output("#{bin}/jstarter --version")
    assert_match "0.6.0", output
  end
end
