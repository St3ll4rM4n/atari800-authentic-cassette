# Installation

Tested on Ubuntu 24.04 (x86_64) with gcc 13, SDL 2.30 and libsndfile 1.2.2.

## Dependencies
Debian / Ubuntu:

    sudo apt install git curl build-essential autoconf automake libtool \
        libsdl2-dev zlib1g-dev libpng-dev libsndfile1-dev

macOS (Homebrew). An earlier revision of the port was built on a Mac; these
commands themselves have not been verified:

    brew install git autoconf automake libtool sdl2 libpng libsndfile
    export CPPFLAGS="-I$(brew --prefix)/include"
    export LDFLAGS="-L$(brew --prefix)/lib"

## Automatic build
    sh scripts/build.sh

## Manual build
### 1. liba8cas
Download
[liba8cas-custom-1.5.3.tgz](https://www.arus.net.pl/FUJI/a8cas-util/uploads/files/liba8cas-custom-1.5.3.tgz)
(SHA-256 `8704c45bd2c80e5ba0eee2be24200ad9fb515d76b11b051013471b38e99ffed3`).
The download may be gzip-compressed; scripts/build.sh handles both.

    tar xf liba8cas-custom-1.5.3.tgz
    cd liba8cas-custom-1.5.3
    autoreconf -fi
    ./configure --prefix="$HOME/a8cas"
    make && make install
    cd ..

### 2. Atari800 with the patch
    git clone https://github.com/atari800/atari800.git
    cd atari800
    git checkout ATARI800_7_3_1
    git apply /path/to/patch/atari800-authentic-cassette.patch
    ./autogen.sh
    ./configure --with-a8cas-libraries="$HOME/a8cas/lib" \
                --with-a8cas-includes="$HOME/a8cas/include"
    make

The configure summary must say `Using A8CAS?....: yes`.

## Running
    LD_LIBRARY_PATH="$HOME/a8cas/lib" src/atari800 -nopatch

On macOS use `DYLD_LIBRARY_PATH` if the library is not found.

The "About the Emulator" screen shows the line
`Cassette port to 7.3.1 by St3ll4rM4n`.

## Using the tape
- Tape menu: Alt+T.
- `CLOAD`: the tape plays by itself. `CSAVE`: set "Record" to yes.
- With the SIO patch (the default) loading and saving are immediate and silent,
  and recording is switched on automatically.
- Keep a copy of valuable tape images, or use `-tape-readonly`.

All options: `DOC/USAGE` in the patched tree.
