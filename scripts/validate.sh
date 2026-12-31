#!/bin/sh
# Validate all pkgs/*.pkg manifests in krwg-tap.
set -eu

errors=0
count=0

for f in pkgs/*.pkg; do
    [ -f "$f" ] || continue
    count=$((count + 1))
    base="$(basename "$f" .pkg)"

    name=""
    repo=""
    lang=""
    build=""
    desc=""
    kind=""
    category=""

    while IFS= read -r line || [ -n "$line" ]; do
        case "$line" in
            ""|\#*) continue ;;
            name=*)     name="${line#name=}" ;;
            repo=*)     repo="${line#repo=}" ;;
            lang=*)     lang="${line#lang=}" ;;
            build=*)    build="${line#build=}" ;;
            desc=*)     desc="${line#desc=}" ;;
            kind=*)     kind="${line#kind=}" ;;
            category=*) category="${line#category=}" ;;
            version=*|license=*|author=*|homepage=*|ai_hint=*|type=*) ;;
            *)
                echo "FAIL $f: unknown key in line: $line" >&2
                errors=$((errors + 1))
                ;;
        esac
    done < "$f"

    if [ -z "$name" ] || [ -z "$repo" ] || [ -z "$lang" ] || [ -z "$build" ] || [ -z "$desc" ]; then
        echo "FAIL $f: missing required field (name, repo, lang, build, desc)" >&2
        errors=$((errors + 1))
    fi
    if [ "$name" != "$base" ]; then
        echo "FAIL $f: name='$name' must match filename '$base'" >&2
        errors=$((errors + 1))
    fi
    case "$repo" in
        https://*) ;;
        *)
            echo "FAIL $f: repo must start with https://" >&2
            errors=$((errors + 1))
            ;;
    esac
    case "$lang" in
        wg|kr|c) ;;
        *)
            echo "FAIL $f: lang must be 'wg', 'kr', or 'c' (got '$lang')" >&2
            errors=$((errors + 1))
            ;;
    esac
    case "$name" in
        *[!a-zA-Z0-9_-]*)
            echo "FAIL $f: invalid characters in name '$name'" >&2
            errors=$((errors + 1))
            ;;
    esac
    if [ -n "$kind" ]; then
        case "$kind" in
            tool|app|lib) ;;
            *)
                echo "FAIL $f: kind must be 'tool', 'app', or 'lib' (got '$kind')" >&2
                errors=$((errors + 1))
                ;;
        esac
    fi
    if [ -n "$category" ]; then
        case "$category" in
            cli|media|net|gui|iot|dev|sec|text) ;;
            *)
                echo "FAIL $f: invalid category '$category' (allowed: cli, media, net, gui, iot, dev, sec, text)" >&2
                errors=$((errors + 1))
                ;;
        esac
    fi
done

if [ "$errors" -gt 0 ]; then
    echo "Validation failed with $errors error(s)." >&2
    exit 1
fi

echo "OK: validated $count package manifest(s) with 0 errors."
