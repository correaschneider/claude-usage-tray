#!/usr/bin/env bash
# Builds dist/: .deb (dpkg-deb), .rpm (rpmbuild in the official fedora image) and .tar.gz.
set -euo pipefail
cd "$(dirname "$0")/.."
VERSION=$(sed -n 's/^__version__ = "\(.*\)"/\1/p' src/claude-usage-tray)
NAME=claude-usage-tray
rm -rf dist build && mkdir -p dist build

stage() {  # $1 = root dir
  install -Dm755 src/$NAME "$1/usr/bin/$NAME"
  install -Dm644 data/$NAME.desktop "$1/usr/share/applications/$NAME.desktop"
  install -Dm644 data/$NAME.desktop "$1/etc/xdg/autostart/$NAME.desktop"
  install -Dm644 data/$NAME.svg "$1/usr/share/icons/hicolor/scalable/apps/$NAME.svg"
  install -Dm644 data/$NAME.png "$1/usr/share/icons/hicolor/256x256/apps/$NAME.png"
  install -Dm644 LICENSE "$1/usr/share/doc/$NAME/copyright"
}

# .deb
R=build/deb; stage $R; mkdir -p $R/DEBIAN
sed "s/@VERSION@/$VERSION/" packaging/deb/control > $R/DEBIAN/control
fakeroot dpkg-deb --build -Zxz $R dist/${NAME}_${VERSION}_all.deb

# .tar.gz (install.sh inside)
T=build/$NAME-$VERSION; mkdir -p $T
cp -r src data LICENSE README.md scripts/install.sh $T/
tar -C build -czf dist/$NAME-$VERSION.tar.gz $NAME-$VERSION

# .rpm
docker run --rm -v "$PWD":/w -w /w fedora:latest bash -c "
  dnf -qy install rpm-build >/dev/null &&
  mkdir -p /root/rpmbuild/SOURCES && cp dist/$NAME-$VERSION.tar.gz /root/rpmbuild/SOURCES/ &&
  rpmbuild -bb --define 'version $VERSION' packaging/rpm/$NAME.spec >/dev/null &&
  cp /root/rpmbuild/RPMS/noarch/*.rpm dist/ && chown $(id -u):$(id -g) dist/*.rpm"

# Arch PKGBUILD with the tarball checksum
sed -e "s/@VERSION@/$VERSION/" -e "s/@SHA256@/$(sha256sum dist/$NAME-$VERSION.tar.gz | cut -d' ' -f1)/" \
  packaging/arch/PKGBUILD > dist/PKGBUILD
(cd dist && sha256sum * > SHA256SUMS)
ls -la dist
