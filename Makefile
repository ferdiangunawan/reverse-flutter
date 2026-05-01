SHELL := /bin/bash
export PATH := $(HOME)/.local/bin:/opt/homebrew/bin:/opt/homebrew/sbin:$(PATH)

CASE ?=
APK ?=
BURP_HOST ?= 127.0.0.1
BURP_PORT ?= 8083
PACKAGE ?=
SERIAL ?=
HOOK ?= hooks/android-ssl-bypass.js

.PHONY: help check install-shortcuts new static apktool jadx mobsfscan mobsf-upload blutter reflutter sign proxy-set proxy-clear frida-server hook hook-ssl hook-root objection-explore objection-ssl objection-root report

help:
	@./scripts/rf.sh help

check:
	@./scripts/rf.sh check

install-shortcuts:
	@./scripts/install-shortcuts.sh

new:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@test -n "$(APK)" || (echo "APK is required"; exit 2)
	@./scripts/rf.sh new "$(CASE)" "$(APK)"

static: apktool jadx mobsfscan

apktool:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@./scripts/rf.sh apktool "$(CASE)"

jadx:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@./scripts/rf.sh jadx "$(CASE)"

mobsfscan:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@./scripts/rf.sh mobsfscan "$(CASE)"

mobsf-upload:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@./scripts/rf.sh mobsf-upload "$(CASE)"

blutter:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@./scripts/rf.sh blutter "$(CASE)"

reflutter:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@BURP_HOST="$(BURP_HOST)" BURP_PORT="$(BURP_PORT)" ./scripts/rf.sh reflutter "$(CASE)"

sign:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@./scripts/rf.sh sign "$(CASE)"

proxy-set:
	@BURP_HOST="$(BURP_HOST)" BURP_PORT="$(BURP_PORT)" ADB_SERIAL="$(SERIAL)" ./scripts/rf.sh proxy set

proxy-clear:
	@ADB_SERIAL="$(SERIAL)" ./scripts/rf.sh proxy clear

frida-server:
	@ADB_SERIAL="$(SERIAL)" ./scripts/rf.sh frida-server

hook:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@PACKAGE="$(PACKAGE)" ADB_SERIAL="$(SERIAL)" ./scripts/rf.sh hook "$(CASE)" "$(HOOK)"

hook-ssl:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@PACKAGE="$(PACKAGE)" ADB_SERIAL="$(SERIAL)" ./scripts/rf.sh hook "$(CASE)" hooks/android-ssl-bypass.js

hook-root:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@PACKAGE="$(PACKAGE)" ADB_SERIAL="$(SERIAL)" ./scripts/rf.sh hook "$(CASE)" hooks/android-root-bypass.js

objection-explore:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@PACKAGE="$(PACKAGE)" ADB_SERIAL="$(SERIAL)" ./scripts/rf.sh objection "$(CASE)" explore

objection-ssl:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@PACKAGE="$(PACKAGE)" ADB_SERIAL="$(SERIAL)" ./scripts/rf.sh objection "$(CASE)" ssl

objection-root:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@PACKAGE="$(PACKAGE)" ADB_SERIAL="$(SERIAL)" ./scripts/rf.sh objection "$(CASE)" root

report:
	@test -n "$(CASE)" || (echo "CASE is required"; exit 2)
	@./scripts/rf.sh report "$(CASE)"
