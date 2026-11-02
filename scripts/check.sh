#!/usr/bin/env bash
# Compiles the app's models and services with the check script, then runs it.
set -e
cd "$(dirname "$0")/.."
mkdir -p .build-check
swiftc TonightsPick/Models/*.swift TonightsPick/Services/*.swift scripts/check/main.swift -o .build-check/check
./.build-check/check