class TexishFonts < Formula
  desc "Typefaces for texish, besides those that it comes with"
  homepage "https://github.com/texish/texish"
  version "0.0.5"
  license all_of: ["OFL-1.1", "Apache-2.0", "MIT"]

  # `packaging/archives.py` writes this file into its output directory with the version and the checksum
  # of the archive filled in. That copy goes into the tap.
  url "https://github.com/texish/texish/releases/download/v#{version}/texish-fonts-#{version}.tar.xz"
  sha256 "2f151f4006cafac01871abc8c30812169703cb28d10ec4d57b2d920278d8e26e"

  # texish looks for share/texish-fonts from where its program is. Each typeface has its license beside it.
  def install
    pkgshare.install "fonts"
  end

  test do
    assert_path_exists pkgshare/"fonts/EB_Garamond/static/EBGaramond-Regular.ttf"
    assert_path_exists pkgshare/"fonts/EB_Garamond/OFL.txt"
  end
end
