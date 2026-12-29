Curses.js
=========

Javascript porting of curses library using Emscripten

## Releases
* [Last Stable](https://github.com/mad4j/curses.js/releases)
* [Nightly Build](https://github.com/mad4j/curses.js/tree/master/dist)

## Building
Requires [Emscripten](https://emscripten.org/docs/getting_started/downloads.html) (tested with 7.0.5).

```sh
./build.sh      # build.bat on Windows
```

The library is written to `dist/` and the demos to `demos/`. Browsers can't run the demos from `file://`, so serve them over HTTP:

```sh
python3 -m http.server -d demos
```

## Using Curses.js
Compile your program against the files in `dist/`:

```sh
emcc app.c -Idist dist/libcurses.o -o app.html \
  -sASYNCIFY --use-preload-plugins \
  --preload-file dist/pdcfont.bmp@pdcfont.bmp \
  --preload-file dist/pdcicon.bmp@pdcicon.bmp
```

* `-sASYNCIFY` lets blocking calls such as `getch()` and `napms()` yield to the browser.
* `--use-preload-plugins` decodes the BMP font before the program starts.

## Projects using Curses.js
* [Rogue.JS](https://github.com/mad4j/rogue.js)
* [Greed.js](https://github.com/mad4j/greed.js)

## Demos
* [HelloWorld](http://mad4j.github.io/curses.js/hellow.html)
* [Fireworks](http://mad4j.github.io/curses.js/firework.html)
* [Rain](http://mad4j.github.io/curses.js/rain.html)
* [Worm](http://mad4j.github.io/curses.js/worm.html)
* [XMas](http://mad4j.github.io/curses.js/xmas.html)
* [TUIDemo](http://mad4j.github.io/curses.js/tuidemo.html)
* [NewDemo](http://mad4j.github.io/curses.js/newdemo.html)
* [NCColour](http://mad4j.github.io/curses.js/nccolour.html) written by Yoran Heling <projects@yorhel.nl>

## References
* [PDCurses.js](https://github.com/coolwanglu/PDCurses.js)
* [PDCurses](https://github.com/wmcbrine/PDCurses) now on GitHub!!!
* [Emscripten](https://github.com/kripken/emscripten/wiki)
* [EMCurses](https://github.com/rhaberkorn/emcurses)
