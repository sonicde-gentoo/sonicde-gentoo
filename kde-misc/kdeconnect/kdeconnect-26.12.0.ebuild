# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="File-free compatibility package for Sonic Connect"
HOMEPAGE="https://github.com/Sonic-DE/sonic-connect"
LICENSE="metapackage"
SLOT="6/6-sonicde"
KEYWORDS="~amd64 ~arm64 ~ppc64 ~x86"
IUSE="bluetooth debug pulseaudio telephony test"

RESTRICT="!test? ( test )"
RDEPEND="~sonicde-base/sonic-connect-${PV}:6[bluetooth=,debug=,pulseaudio=,telephony=,test=]"
