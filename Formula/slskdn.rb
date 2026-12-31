class Slskdn < Formula
  desc "Unofficial slskd fork with batteries-included Soulseek features"
  homepage "https://github.com/burgercrisis/slskdNPlusPlus"
  license "AGPL-3.0-or-later"
  version "20261222-slskdn.355"
  on_linux do
    url "https://github.com/burgercrisis/slskdNPlusPlus/releases/download/build-main-20261222-slskdn.355/slskdn-main-linux-glibc-x64.zip"
    sha256 "9294ba6c6cb6359467613feb44f919ebc1c3fba4a18c433d2f184a8c6f9fe661"
  end
  def install
    libexec.install Dir["*"]
    (bin/"slskd").write_exec_script libexec/"slskd"
    (bin/"slskdn").write_exec_script libexec/"slskd"
    if (libexec/"vpn-agent/slskdN-vpn-agent").exist?
      (bin/"slskdN-vpn-agent").write_exec_script libexec/"vpn-agent/slskdN-vpn-agent"
    end
  end
end
