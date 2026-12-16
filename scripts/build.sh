#!/bin/sh
# Downloads Atari800 and liba8cas, applies the patch and builds both in build/.
# UPSTREAM_URL and A8CAS_ARCHIVE may point to local copies.
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
BUILD="$ROOT/build"
UPSTREAM_URL=${UPSTREAM_URL:-https://github.com/atari800/atari800.git}
UPSTREAM_TAG=ATARI800_7_3_1
A8CAS_URL=https://www.arus.net.pl/FUJI/a8cas-util/uploads/files/liba8cas-custom-1.5.3.tgz
A8CAS_SHA256=8704c45bd2c80e5ba0eee2be24200ad9fb515d76b11b051013471b38e99ffed3

if [ -e "$BUILD" ]; then
	echo "$BUILD already exists; remove or rename it first." >&2
	exit 1
fi
mkdir -p "$BUILD"
cd "$BUILD"

if [ -n "${A8CAS_ARCHIVE:-}" ]; then
	cp "$A8CAS_ARCHIVE" liba8cas.tar
else
	curl -fL -o liba8cas.tar "$A8CAS_URL"
fi
# The server may send the archive gzip-compressed (curl keeps it that way, a
# web browser unpacks it). The checksum is that of the plain tar inside.
if gzip -t liba8cas.tar 2>/dev/null; then
	mv liba8cas.tar liba8cas.tar.gz
	gzip -d liba8cas.tar.gz
fi
if command -v sha256sum >/dev/null 2>&1; then
	SUM=$(sha256sum liba8cas.tar | cut -d' ' -f1)
else
	SUM=$(shasum -a 256 liba8cas.tar | cut -d' ' -f1)
fi
if [ "$SUM" != "$A8CAS_SHA256" ]; then
	echo "liba8cas archive has an unexpected checksum: $SUM" >&2
	exit 1
fi

tar xf liba8cas.tar
(
	cd liba8cas-custom-1.5.3
	autoreconf -fi
	./configure --prefix="$BUILD/a8cas"
	make
	make install
)

git clone "$UPSTREAM_URL" atari800
(
	cd atari800
	git checkout -q "$UPSTREAM_TAG"
	git apply --whitespace=error "$ROOT/patch/atari800-authentic-cassette.patch"
	./autogen.sh
	./configure --with-a8cas-libraries="$BUILD/a8cas/lib" \
		--with-a8cas-includes="$BUILD/a8cas/include" "$@"
	grep -q "define HAVE_LIBA8CAS 1" src/config.h || {
		echo "liba8cas was not detected, see config.log" >&2
		exit 1
	}
	make
)

echo
echo "Done. Run with:"
echo "  LD_LIBRARY_PATH=$BUILD/a8cas/lib $BUILD/atari800/src/atari800 -nopatch"
