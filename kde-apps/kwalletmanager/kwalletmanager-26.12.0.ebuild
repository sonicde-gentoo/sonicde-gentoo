# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="File-free compatibility package for Sonic Keyring Manager"
HOMEPAGE="https://github.com/Sonic-DE/sonic-keyring-manager"
LICENSE="metapackage"
SLOT="6/6-sonicde"
KEYWORDS="~amd64 ~arm64 ~ppc64 ~riscv ~x86"
IUSE="debug +handbook"

RDEPEND="~sonicde-base/sonic-keyring-manager-${PV}:6[debug=,handbook=]"
