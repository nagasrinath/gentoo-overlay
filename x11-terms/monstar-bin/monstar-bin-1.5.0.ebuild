# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

MY_P="monstar-${PV}-x86_64-linux"

DESCRIPTION="CPU-rendered Wayland terminal emulator based on libghostty (prebuilt)"
HOMEPAGE="https://github.com/rockorager/monstar"
SRC_URI="https://github.com/rockorager/monstar/releases/download/v${PV}/${MY_P}.tar.gz"
S="${WORKDIR}/${MY_P}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="strip"

RDEPEND="
	>=sys-libs/glibc-2.36
	dev-libs/wayland
	media-libs/fontconfig
	media-libs/freetype
	media-libs/harfbuzz:=
	x11-libs/libxkbcommon
"

QA_PREBUILT="usr/bin/monstar"

src_install() {
	dobin bin/monstar
	domenu share/applications/dev.rockorager.monstar.desktop
	doicon -s scalable share/icons/hicolor/scalable/apps/dev.rockorager.monstar.svg
	doman share/man/man1/monstar.1 share/man/man5/monstar.5
	dodoc README.md
	docinto examples
	dodoc share/doc/monstar/examples/50-monstar.conf
	insinto /usr/share
	doins -r share/monstar share/terminfo
}
