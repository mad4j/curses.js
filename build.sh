#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

INCLUDES="-Ipdcurses34 -Ipdcurses34/pdcurses -Ipdcurses34/sdl1"

echo Building curses.js
emcc --version

echo Removing folders
rm -rf out dist demos
mkdir out dist demos

echo Copy files in dist/ folder
cp *.bmp dist/
cp pdcurses34/curses.h pdcurses34/term.h dist/

echo
echo BUILDING library
echo ----------------
for I in pdcurses34/pdcurses/*.c pdcurses34/sdl1/*.c; do
	echo Building $I
	emcc -O2 -c $I $INCLUDES -o out/$(basename $I .c).o
done
emcc -r out/*.o -o dist/libcurses.o
chmod -x dist/libcurses.o

echo
echo BUILDING demos/
echo ---------------
cp *.bmp demos/
cd demos
for I in ../pdcurses34/demos/*.c; do
	NAME=$(basename $I .c)
	# tui.c is not a program: it is linked into tuidemo
	[ $NAME = tui ] && continue
	EXTRA=
	[ $NAME = tuidemo ] && EXTRA=../pdcurses34/demos/tui.c
	echo Building $NAME
	emcc -O3 $I $EXTRA -I../pdcurses34 ../dist/libcurses.o -o $NAME.html \
		-sASYNCIFY --use-preload-plugins \
		--preload-file pdcfont.bmp --preload-file pdcicon.bmp \
		--shell-file ../template.html -sEXPORTED_RUNTIME_METHODS=requestFullscreen
done
rm *.bmp

echo FINISHED
