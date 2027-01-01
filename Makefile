# Antyam — build, test, package and install helpers.
# Host builds use the Blood toolchain (v0.0.30) and the native UI stack.

BLOOD ?= blood
CC_LINUX ?= $(HOME)/.local/wgpu-native/bin/wgpu-clang
BLOOD_CC ?= $(CC_LINUX)

.PHONY: check test verify build build-linux build-windows build-macos package-linux package-windows package-macos install install-uninstall clean

check:
	BLOOD_CC="$(BLOOD_CC)" $(BLOOD) check

test:
	BLOOD_CC="$(BLOOD_CC)" $(BLOOD) test

verify:
	BLOOD_CC="$(BLOOD_CC)" scripts/verify.sh

build: build-linux

build-linux:
	mkdir -p dist
	BLOOD_CC="$(BLOOD_CC)" $(BLOOD) build --release --opt s --lto thin antyam.main -o dist/antyam-linux

build-windows:
	scripts/build-windows.sh

build-macos:
	scripts/build-macos.sh

package-linux: build-linux
	scripts/package-linux.sh

package-windows:
	scripts/build-windows.sh
	packaging/windows/build-installers.sh

package-macos:
	scripts/build-macos.sh

install: build-linux
	packaging/linux/install.sh

install-uninstall:
	packaging/linux/install.sh --uninstall

clean:
	rm -rf dist/Antyam-linux-* dist/antyam-linux dist/antyam-macos "dist/Antyam.app" dist/Antyam-macOS.zip
