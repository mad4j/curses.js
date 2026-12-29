@ECHO OFF
SETLOCAL ENABLEDELAYEDEXPANSION

CD /D "%~dp0"

ECHO Building curses.js
ECHO using...
CMD /C emcc --version || GOTO :error

ECHO Removing folders
IF EXIST out RD /Q /S out
MD out

IF EXIST dist RD /Q /S dist
MD dist

IF EXIST demos RD /Q /S demos
MD demos

ECHO Copy files in dist\ folder
COPY *.bmp dist\ || GOTO :error
COPY pdcurses34\curses.h dist\ || GOTO :error
COPY pdcurses34\term.h dist\ || GOTO :error

ECHO.
ECHO BUILDING library
ECHO ----------------

SET "OBJECTS="
FOR %%I IN (pdcurses34\pdcurses\*.c pdcurses34\sdl1\*.c) DO (
	ECHO Building %%~nxI
	CMD /C emcc -Oz -c %%I -Ipdcurses34 -Ipdcurses34\pdcurses -Ipdcurses34\sdl1 -o out\%%~nI.o || GOTO :error
	SET "OBJECTS=!OBJECTS! out\%%~nI.o"
)
CMD /C emcc -r %OBJECTS% -o dist\libcurses.o || GOTO :error

ECHO.
ECHO BUILDING demos\
ECHO ---------------
COPY *.bmp demos\ || GOTO :error
CD demos
FOR %%I IN (..\pdcurses34\demos\*.c) DO (
	REM tui.c is not a program: it is linked into tuidemo
	IF NOT "%%~nI" == "tui" (
		SET "EXTRA="
		IF "%%~nI" == "tuidemo" SET "EXTRA=..\pdcurses34\demos\tui.c"
		ECHO Building %%~nI
		CMD /C emcc -O3 %%I !EXTRA! -I..\pdcurses34 ..\dist\libcurses.o -o %%~nI.html -sASYNCIFY --use-preload-plugins --preload-file pdcfont.bmp --preload-file pdcicon.bmp --shell-file ..\template.html -sEXPORTED_RUNTIME_METHODS=requestFullscreen || GOTO :error
	)
)
DEL *.bmp
CD ..

ECHO FINISHED
EXIT /B 0

:error
ECHO BUILD FAILED
EXIT /B 1
