# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

ECM_NONGUI="true"
KFMIN=6.27.0
QTMIN=6.11.0
inherit ecm

if [[ ${PV} == *9999* ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/Sonic-DE/sonic-partition-manager-core.git"
else
	SRC_URI="https://github.com/Sonic-DE/sonic-partition-manager-core/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
	S="${WORKDIR}/sonic-partition-manager-core-${PV}"
	KEYWORDS="~amd64 ~arm64 ~ppc64 ~x86"
fi

DESCRIPTION="Library for managing partitions in SonicDE"
HOMEPAGE="https://github.com/Sonic-DE/sonic-partition-manager-core"

LICENSE="GPL-3"
SLOT="6/14"

# bug 689468, tests need polkit etc.
RESTRICT="test"

DEPEND="
	>=dev-qt/qtbase-${QTMIN}:6[dbus,gui,widgets]
	>=sonicde-frameworks/sonic-frameworks-core-addons-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-internationalization-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-widgets-addons-${KFMIN}:6
	>=sys-apps/util-linux-2.33.2
	sonicde-base/sonic-polkit:0
"
RDEPEND="${DEPEND}"
BDEPEND="virtual/pkgconfig"

RDEPEND+=" !<sys-libs/kpmcore-26.12.0 !sys-libs/kpmcore:6/10 !sys-libs/kpmcore:6/14"
PDEPEND+=" ~sys-libs/kpmcore-26.12.0:6/14-sonicde"
