# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

ECM_HANDBOOK="optional"
ECM_TEST="true"
KFMIN=6.27.0
QTMIN=6.11.0
inherit ecm optfeature xdg

if [[ ${PV} == *9999* ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/Sonic-DE/sonic-text-editor.git"
else
	SRC_URI="https://github.com/Sonic-DE/sonic-text-editor/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
	S="${WORKDIR}/sonic-text-editor-${PV}"
	KEYWORDS="~amd64 ~arm64 ~ppc64 ~x86"
fi

DESCRIPTION="SonicDE text editors (Kate and KWrite) with plugins"
HOMEPAGE="https://github.com/Sonic-DE/sonic-text-editor"

LICENSE="GPL-2 LGPL-2 LGPL-2+ MIT"
SLOT="6"
IUSE="+filebrowser lspclient +projects +snippets sql telemetry"

# slot op: Uses Qt6::GuiPrivate for qtx11extras_p.h
DEPEND="
	dev-cpp/gpgmepp:=
	dev-libs/kdsingleapplication:=
	>=dev-qt/qtbase-${QTMIN}:6=[concurrent,dbus,gui,network,widgets,xml,X]
	>=dev-qt/qtdeclarative-${QTMIN}:6
	>=sonicde-frameworks/sonic-frameworks-app-info-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-archive-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-autocomplete-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-core-addons-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-crash-handler-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-data-views-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-dbus-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-gui-addons-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-icon-themes-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-internationalization-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-io-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-logging-6.31.0:6
	>=sonicde-frameworks/sonic-frameworks-progress-ui-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-settings-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-settings-ui-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-syntax-highlighting-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-text-codec-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-text-editor-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-text-widgets-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-ui-components-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-widgets-addons-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-windowsystem-${KFMIN}:6
	>=sonicde-frameworks/sonic-frameworks-xml-gui-${KFMIN}:6
	virtual/libintl
	filebrowser? ( >=sonicde-frameworks/sonic-frameworks-bookmarks-${KFMIN}:6 )
	lspclient? ( >=sonicde-frameworks/sonic-frameworks-data-models-${KFMIN}:6 )
	projects? ( >=sonicde-frameworks/sonic-frameworks-addons-downloader-${KFMIN}:6 )
	snippets? ( >=sonicde-frameworks/sonic-frameworks-addons-downloader-${KFMIN}:6 )
	sql? (
		>=dev-libs/qtkeychain-0.14.2:=[qt6(+)]
		>=dev-qt/qtbase-${QTMIN}:6[sql]
	)
	telemetry? ( >=sonicde-frameworks/sonic-frameworks-user-feedback-${KFMIN}:6 )
"
RDEPEND="${DEPEND}"

RDEPEND+="
	!<kde-apps/kate-26.12.0 !kde-apps/kate:6/6
	!<kde-apps/kwrite-26.12.0 !kde-apps/kwrite:6/6
	!<kde-apps/kate-lib-26.12.0 !kde-apps/kate-lib:6/6
	!<kde-apps/kate-addons-26.12.0 !kde-apps/kate-addons:6/6
	!<kde-apps/kate-common-26.12.0 !kde-apps/kate-common:0/0
"
PDEPEND+="
	~kde-apps/kate-26.12.0:6/6-sonicde
	~kde-apps/kwrite-26.12.0:6/6-sonicde
	~kde-apps/kate-lib-26.12.0:6/6-sonicde
	~kde-apps/kate-addons-26.12.0:6/6-sonicde
	~kde-apps/kate-common-26.12.0:0/0-sonicde
"

CMAKE_SKIP_TESTS=(
	{session_manager,sessions_action}_test # tests hang
	kateapp-file_history_tests
)

src_configure() {
	local mycmakeargs=(
		-DBUILD_filebrowser=$(usex filebrowser)
		-DBUILD_lspclient=$(usex lspclient)
		-DBUILD_project=$(usex projects)
		-DBUILD_snippets=$(usex snippets)
		-DBUILD_katesql=$(usex sql)
		$(cmake_use_find_package telemetry KF6UserFeedback)
	)
	ecm_src_configure
}

pkg_postinst() {
	xdg_pkg_postinst

	if [[ -z "${REPLACING_VERSIONS}" ]]; then
		optfeature "Markdown text previews" "kde-misc/markdownpart:${SLOT}"
		optfeature "DOT graph file previews" "media-gfx/kgraphviewer"
	fi
}
