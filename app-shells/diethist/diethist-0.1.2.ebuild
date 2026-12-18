# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	allocator-api2@0.2.21
	anstream@1.0.0
	anstyle@1.0.14
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	approx@0.5.1
	autocfg@1.5.1
	bitflags@1.3.2
	bitflags@2.13.1
	bumpalo@3.20.3
	by_address@1.2.1
	castaway@0.2.4
	cc@1.4.4
	cfg-if@1.0.4
	clap@4.6.6
	clap_builder@4.6.6
	clap_derive@4.6.4
	clap_lex@1.1.0
	colorchoice@1.0.5
	compact_str@0.9.1
	convert_case@0.10.0
	crossterm@0.29.0
	crossterm_winapi@0.9.1
	darling@0.24.1
	darling_core@0.24.1
	darling_macro@0.24.1
	defmt@1.1.1
	defmt-macros@1.1.1
	defmt-parser@1.0.0
	deranged@0.5.8
	derive_more@2.1.1
	derive_more-impl@2.1.1
	document-features@0.2.12
	either@1.18.0
	equivalent@1.0.2
	errno@0.3.14
	fallible-iterator@0.3.0
	fallible-streaming-iterator@0.1.9
	find-msvc-tools@0.1.11
	foldhash@0.2.0
	hashbrown@0.16.1
	hashbrown@0.17.1
	hashlink@0.12.1
	heck@0.5.0
	ident_case@1.0.1
	indoc@2.0.7
	instability@0.3.13
	is_terminal_polyfill@1.70.2
	itertools@0.14.0
	itoa@1.0.18
	jiff@0.2.35
	jiff-core@0.1.0
	jiff-static@0.2.35
	jiff-tzdb@0.1.8
	jiff-tzdb-platform@0.1.3
	js-sys@0.3.104
	kasuari@0.4.12
	libc@0.2.189
	libm@0.2.16
	libsqlite3-sys@0.38.2
	line-clipping@0.3.8
	linux-raw-sys@0.12.1
	litrs@1.0.0
	lock_api@0.4.14
	log@0.4.34
	lru@0.18.3
	memchr@2.8.3
	mio@1.2.2
	nucleo-matcher@0.3.1
	num-conv@0.2.2
	num-traits@0.2.19
	num_threads@0.1.7
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	palette@0.7.7
	palette_derive@0.7.7
	palette_math@0.7.7
	parking_lot@0.12.5
	parking_lot_core@0.9.12
	pkg-config@0.3.34
	portable-atomic@1.15.0
	portable-atomic-util@0.2.7
	powerfmt@0.2.0
	proc-macro2@1.0.107
	quote@1.0.47
	ratatui@0.30.2
	ratatui-core@0.1.2
	ratatui-crossterm@0.1.2
	ratatui-widgets@0.3.2
	redox_syscall@0.5.18
	rsqlite-vfs@0.1.1
	rusqlite@0.40.2
	rustc_version@0.4.1
	rustix@1.1.4
	rustversion@1.0.23
	ryu@1.0.23
	scopeguard@1.2.0
	semver@1.0.28
	serde@1.0.229
	serde_core@1.0.229
	serde_derive@1.0.229
	shlex@2.0.1
	signal-hook@0.3.18
	signal-hook-mio@0.2.5
	signal-hook-registry@1.4.8
	smallvec@1.15.2
	sqlite-wasm-rs@0.5.5
	static_assertions@1.1.0
	strsim@0.11.1
	strum@0.28.0
	strum_macros@0.28.0
	syn@2.0.119
	syn@3.0.4
	thiserror@2.0.20
	thiserror-impl@2.0.20
	time@0.3.55
	time-core@0.1.9
	unicode-ident@1.0.24
	unicode-segmentation@1.13.3
	unicode-truncate@2.0.1
	unicode-width@0.2.2
	utf8parse@0.2.2
	vcpkg@0.2.15
	wasi@0.11.1+wasi-snapshot-preview1
	wasm-bindgen@0.2.127
	wasm-bindgen-macro@0.2.127
	wasm-bindgen-macro-support@0.2.127
	wasm-bindgen-shared@0.2.127
	winapi@0.3.9
	winapi-i686-pc-windows-gnu@0.4.0
	winapi-x86_64-pc-windows-gnu@0.4.0
	windows-link@0.2.1
	windows-sys@0.61.2
"

RUST_MIN_VER="1.85.0"

inherit cargo

DESCRIPTION="SQLite-backed shell history with fuzzy Ctrl-R search, for bash, fish and zsh"
HOMEPAGE="https://github.com/nagasrinath/diethist"
SRC_URI="
	https://github.com/nagasrinath/diethist/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="MIT"
# Dependent crate licenses; the bundled SQLite is public domain
LICENSE+=" Apache-2.0 MIT MPL-2.0 Unicode-3.0 ZLIB public-domain"
SLOT="0"
KEYWORDS="~amd64"

QA_FLAGS_IGNORED="usr/bin/${PN}"

src_install() {
	cargo_src_install
	dodoc README.md
}

pkg_postinst() {
	elog "Add one line to your shell's configuration to use diethist:"
	elog '  eval "$(diethist init)"        # ~/.bashrc'
	elog '  diethist init fish | source    # ~/.config/fish/config.fish'
	elog '  eval "$(diethist init zsh)"    # ~/.zshrc'
}
