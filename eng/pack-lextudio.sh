#!/usr/bin/env bash
# Packs this fork as LeXtudio.Diagnostics.Runtime into artifacts/lextudio.
# Usage: eng/pack-lextudio.sh <version>
set -euo pipefail
version=${1:?A package version is required.}
cd "$(dirname "$0")/.."
mkdir -p artifacts/lextudio
dotnet pack src/Microsoft.Diagnostics.Runtime -c Release -o artifacts/lextudio \
  -p:PackageId=LeXtudio.Diagnostics.Runtime \
  -p:PackageVersion="$version" \
  -p:Title="LeXtudio fork of ClrMD" \
  -p:Authors="Microsoft and LeXtudio Inc." \
  -p:Description="LeXtudio fork of the Microsoft ClrMD library (Microsoft.Diagnostics.Runtime) with fixes that upstream does not have yet. Not published or supported by Microsoft." \
  -p:PackageProjectUrl=https://github.com/lextudio/clrmd \
  -p:PackageReleaseNotes=https://github.com/lextudio/clrmd/commits/opendevelop
test -f "artifacts/lextudio/LeXtudio.Diagnostics.Runtime.$version.nupkg"
