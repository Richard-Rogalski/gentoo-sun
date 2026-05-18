# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Closed-source illumos firmware files"
HOMEPAGE="https://illumos.org/docs/developers/build/" # TODO find a better homepage
SRC_URI="https://download.smartos.org/pub/build/illumos/on-closed-bins.i386.tar.bz2
	non-redistributable? ( https://download.smartos.org/pub/build/illumos/on-closed-bins-nd.i386.tar.bz2 )"

LICENSE="all-rights-reserved" # TODO fill all this in
SLOT="0"
KEYWORDS="" # TODO

IUSE="+non-redistributable"

RESTRICT="binchecks strip test mirror bindist"
#	non-redistributable? ( mirror bindist )" # I don't trust the redristribute friendly terms

DEPEND=""
RDEPEND="${DEPEND}"
BDEPEND=""

S="${WORKDIR}/closed"

src_install() {
	insinto /opt/onbld/
	doins -r "$S"
	# TODO
	#doexe for the executables
	#dolib.so for the libraries
}
