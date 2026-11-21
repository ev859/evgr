# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Open source AI coding agent for the terminal"
HOMEPAGE="https://opencode.ai https://github.com/anomalyco/opencode"

SRC_URI="
	amd64? ( https://github.com/anomalyco/opencode/releases/download/v${PV}/opencode-linux-x64.tar.gz -> ${P}-x64.tar.gz )
	arm64? ( https://github.com/anomalyco/opencode/releases/download/v${PV}/opencode-linux-arm64.tar.gz -> ${P}-arm64.tar.gz )
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="strip mirror"

S="${WORKDIR}"

src_install() {
	dobin opencode
}
