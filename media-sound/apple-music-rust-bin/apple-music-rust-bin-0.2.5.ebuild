# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker xdg

MY_PN="${PN%-bin}"

DESCRIPTION="Native lossless desktop player for an Apple Music subscription (prebuilt)"
HOMEPAGE="https://github.com/cheditx/apple-music-rust"
SRC_URI="https://github.com/cheditx/${MY_PN}/releases/download/v${PV}/${MY_PN}-linux-x64.deb -> ${P}-amd64.deb"
S="${WORKDIR}"

# Own code: MIT or Apache-2.0. The am-auth modules ported from hiro are
# AGPL-3.0-only; am-fps (from kotone) is MIT; OpenH264 is compiled in (BSD-2).
LICENSE="|| ( MIT Apache-2.0 ) AGPL-3 BSD-2"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="bindist mirror strip"

# Linked: glibc, libstdc++, ALSA. Loaded at runtime (dlopen): Wayland, X11,
# xkbcommon, D-Bus; upstream's .deb also asks for a Vulkan loader.
RDEPEND="
	>=sys-libs/glibc-2.35
	media-libs/alsa-lib
	media-libs/vulkan-loader
	sys-apps/dbus
	dev-libs/wayland
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXi
	x11-libs/libxkbcommon[X]
"

QA_PREBUILT="usr/bin/${MY_PN}"

src_install() {
	dobin usr/bin/${MY_PN}

	insinto /usr/share
	doins -r usr/share/applications usr/share/icons

	dodoc usr/share/doc/${MY_PN}/LICENSE-THIRD-PARTY.md
}
