# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="File-free compatibility package for Sonic Partition Manager Core"
HOMEPAGE="https://github.com/Sonic-DE/sonic-partition-manager-core"
LICENSE="metapackage"
SLOT="6/14-sonicde"
KEYWORDS="~amd64 ~arm64 ~ppc64 ~x86"
IUSE="debug"

RDEPEND="~sonicde-base/sonic-partition-manager-core-${PV}:6[debug=]"
