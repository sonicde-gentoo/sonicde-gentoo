# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="File-free compatibility package for Sonic Text Editor (kate-common)"
HOMEPAGE="https://github.com/Sonic-DE/sonic-text-editor"
LICENSE="metapackage"
SLOT="0/0-sonicde"
KEYWORDS="~amd64 ~arm64 ~ppc64 ~riscv ~x86"

RDEPEND="~sonicde-base/sonic-text-editor-${PV}:6"
