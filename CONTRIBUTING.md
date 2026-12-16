# Contributing

## Reporting a problem
Open an issue and give: operating system, how the emulator was started, the
tape format, the turbo system and loader, and the steps. Do not attach ROMs or
commercial software.

## Changing the code
The repository holds a patch, so edit a patched tree and regenerate it:

    git clone https://github.com/atari800/atari800.git
    cd atari800
    git checkout ATARI800_7_3_1
    git apply /path/to/patch/atari800-authentic-cassette.patch
    # edit; for new files also: git add -N <file>
    git diff HEAD > /path/to/patch/atari800-authentic-cassette.patch

Rules:
- Code, comments and documentation in English.
- Do not copy liba8cas code into the patch and do not modify the library.
- Keep the build without the library (`--without-a8cas`) working.
- Report only tests that were run.
