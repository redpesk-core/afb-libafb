#!/bin/sh

here=$(dirname $0)
dir_rplu=$HOME/.locenv/socle/include
dir_bind=$HOME/.locenv/afb/include
dir_afb=$HOME/.locenv/afb/include/libafb

export CPATH="$dir_rplu:$dir_bind:$dir_afb:$cpath:$CPATH"
incs="-I$dir_rplu -I$dir_bind -I$dir_afb"

doit() {

	echo
	figlet cppcheck 2>/dev/null || echo C P P C H E C K
	echo
	cppcheck src/libafb

	echo
	figlet clang 2>/dev/null || echo C L A N G
	echo
	clang --analyze -Xclang -analyzer-config -Xclang deadcode=false --analyzer-output text $incs src/libafb/*/*.c

	echo
	figlet gcc 2>/dev/null || echo G C C
	echo
	gcc -fanalyzer $incs src/libafb/*/*.c

	echo
	figlet clang-tidy 2>/dev/null || echo C L A N G - T I D Y
	echo
	clang-tidy -p build/compile_commands.json -config-file .clang-tidy  src/libafb/*/*.c
}

doit 2>&1 | tee analyze.output
