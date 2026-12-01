#!/usr/bin/env bash
set -euo pipefail

repo_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
build_dir="$(mktemp -d)"
trap 'rm -rf "$build_dir"' EXIT

package_dir="$build_dir/helloworld"
mkdir -p "$package_dir/DEBIAN" \
  "$package_dir/usr/local/bin" \
  "$package_dir/usr/share/doc/helloworld"

gcc -Wall -Wextra -Werror \
  -o "$package_dir/usr/local/bin/helloworld" \
  "$repo_dir/source/helloworld.c"
cp "$repo_dir/source/README.md" "$package_dir/usr/share/doc/helloworld/"
cp "$repo_dir/source/user_guide.txt" "$package_dir/usr/share/doc/helloworld/"
cp "$repo_dir/metadata/control" "$package_dir/DEBIAN/control"
chmod 755 "$package_dir/usr/local/bin/helloworld"

dpkg-deb --build --root-owner-group "$package_dir" "$build_dir/helloworld.deb"
cp "$build_dir/helloworld.deb" "$repo_dir/helloworld.deb"
printf 'Created %s\n' "$repo_dir/helloworld.deb"
ls -lh "$repo_dir/helloworld.deb"
