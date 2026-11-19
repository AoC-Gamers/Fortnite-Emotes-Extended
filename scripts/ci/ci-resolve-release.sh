#!/usr/bin/env bash

set -euo pipefail

tag_name="${1:-}"

if [[ -z "$tag_name" ]]; then
  echo "Usage: $0 <tag-name>" >&2
  exit 1
fi

if [[ "$tag_name" != sourcemod/v* ]]; then
  echo "Unsupported release tag: $tag_name" >&2
  exit 1
fi

version="${tag_name#sourcemod/v}"

if [[ ! "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+([-.][0-9A-Za-z.-]+)?$ ]]; then
  echo "Tag version '$version' is not valid SemVer." >&2
  exit 1
fi

release_name="SourceMod ${version}"
prerelease=false

if [[ "$version" == *-* ]]; then
  prerelease=true
fi

printf '%s\n' \
  "component=fortnite-emotes-extended" \
  "version=$version" \
  "release_name=$release_name" \
  "prerelease=$prerelease" >> "${GITHUB_OUTPUT:-/dev/stdout}"
