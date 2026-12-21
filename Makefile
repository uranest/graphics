# graphics
NAME     := graphics
HAS      := SDL2 GL
COPY     := SDL2 raylib GL glfw
APT      := libsdl2-dev libsdl2-2.0-0 libraylib-dev libraylib4 libgl1-mesa-dev libglfw3-dev libglfw3
DNF      := SDL2-devel raylib-devel mesa-libGL-devel glfw-devel
PACMAN   := sdl2 raylib mesa glfw
ZYPPER   := libSDL2-devel raylib-devel Mesa-libGL-devel glfw3-devel
APK      := sdl2 sdl2-dev raylib raylib-dev mesa-gl glfw glfw-dev
BREW     := sdl2 raylib glfw
CHOCO    := sdl2
WINGET   := libsdl2
SCOOP    := sdl2
INSTALL  := pkg
OPTIONAL := 0
LLAMA    ?= /tmp/llama.cpp
OSNOTE   := linux macos windows, every arch

# Native C libraries for this ura package.
#   make / make native   install the C library if it is missing
#   make check           report os, arch, and whether the library is present
#   make clean           drop ./native copies

.PHONY: all native check clean help

all: native

help:
	@echo "make         install the C library if it is missing ($(OSNOTE))"
	@echo "make check   report os, arch, and whether the library is present"
	@echo "make clean   remove ./native copies"

native:
	@HAS="$(HAS)" APT="$(APT)" DNF="$(DNF)" PACMAN="$(PACMAN)" ZYPPER="$(ZYPPER)" \
	 APK="$(APK)" BREW="$(BREW)" CHOCO="$(CHOCO)" WINGET="$(WINGET)" SCOOP="$(SCOOP)" \
	 COPY="$(COPY)" NAME="$(NAME)" INSTALL="$(INSTALL)" OPTIONAL="$(OPTIONAL)" \
	 LLAMA="$(LLAMA)" LIBDIRS="$(LIBDIRS)" sh "$(CURDIR)/native.sh"

check:
	@HAS="$(HAS)" CHECK=1 NAME="$(NAME)" LLAMA="$(LLAMA)" LIBDIRS="$(LIBDIRS)" sh "$(CURDIR)/native.sh"

clean:
	rm -rf native/*.so native/*.so.* native/*.dylib native/*.dll native/*.a native/*.lib
