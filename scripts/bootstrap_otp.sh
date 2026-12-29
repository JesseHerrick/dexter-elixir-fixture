#!/bin/sh
# Build the OTP 29.2 backport used by the full-size fixture and register it in mise.
set -eu

otp_version=29.2
mise_version="erlang@${otp_version}-large"
patch_commit=e4d2f995f8015f7050aea7e4fdcac7468824e95c
source_sha256=b5d2a40c3503c0f2e930e69eb349b50cdf6a52dbcbc56c7efc8c0942dd27d0b1
patch_sha256=dfde2abb0626600f8ba1b42b24d9789984a751aac5d3d6de09b25ce0884bddba

fail() {
  printf '%s\n' "$*" >&2
  exit 1
}

verify_otp() {
  "$1/bin/erl" +zmml 262144 +zmel 4194304 +MIscs 2048 -noshell -noinput -eval '
    [Version] = init:get_plain_arguments(),
    Expected = iolist_to_binary([Version, "\n"]),
    {ok, Expected} = file:read_file(filename:join(
      [code:root_dir(), "releases", erlang:system_info(otp_release), "OTP_VERSION"])),
    262144 = erlang:system_info(module_limit),
    4194304 = erlang:system_info(export_limit),
    {ok, _} = application:ensure_all_started(ssl),
    halt().
  ' -extra "$otp_version"
}

fetch() {
  url=$1
  file=$2
  expected=$3
  curl --fail --silent --show-error --location --retry 3 \
    --proto '=https' --proto-redir '=https' --output "$file" "$url"
  if command -v sha256sum >/dev/null 2>&1; then
    printf '%s  %s\n' "$expected" "$file" | sha256sum -c -
  else
    printf '%s  %s\n' "$expected" "$file" | shasum -a 256 -c -
  fi
}

[ "$#" -eq 0 ] || fail "Usage: $0 (optional env: OTP_BUILD_JOBS, OTP_OPENSSL_PREFIX)"
command -v mise >/dev/null 2>&1 || fail 'Install mise before running this script.'
# Isolate configure and the VM check from flags supplied by the caller or mise.
unset ERL_FLAGS ERL_AFLAGS ERL_ZFLAGS
export ERL_CRASH_DUMP_SECONDS=0

if installed=$(mise where "$mise_version" 2>/dev/null); then
  verify_otp "$installed" || fail "Existing $mise_version at $installed failed verification."
  printf '%s\n' "$mise_version is already installed at $installed."
  exit 0
fi

case "$(uname -s)" in
  Darwin|Linux) ;;
  *) fail 'The OTP bootstrap supports macOS and Linux.' ;;
esac

prefix="${XDG_DATA_HOME:-$HOME/.local/share}/dexter-elixir-fixture/otp-${otp_version}-large"
case "$prefix" in
  /*) ;;
  *) fail 'XDG_DATA_HOME must be an absolute path.' ;;
esac

if [ ! -e "$prefix" ]; then
  mkdir -p "${prefix%/*}"
  workdir=$(mktemp -d "${prefix%/*}/.build-otp.XXXXXXXX")
  trap 'rm -rf "$workdir"' EXIT
  trap 'exit 1' HUP INT TERM

  jobs=${OTP_BUILD_JOBS:-$(getconf _NPROCESSORS_ONLN 2>/dev/null || printf '2')}
  case "$jobs" in
    ''|*[!0-9]*) fail 'OTP_BUILD_JOBS must be a positive integer.' ;;
  esac
  [ "$jobs" -gt 0 ] || fail 'OTP_BUILD_JOBS must be a positive integer.'
  openssl=${OTP_OPENSSL_PREFIX:-}
  if [ -z "$openssl" ] && [ "$(uname -s)" = Darwin ] && command -v brew >/dev/null 2>&1; then
    openssl=$(brew --prefix openssl@3)
  fi

  (
    cd "$workdir"
    archive="otp_src_${otp_version}.tar.gz"
    fetch "https://github.com/erlang/otp/releases/download/OTP-${otp_version}/$archive" "$archive" "$source_sha256"
    fetch "https://github.com/erlang/otp/commit/${patch_commit}.patch" limits.patch "$patch_sha256"
    tar -xzf "$archive"
    cd "otp_src_${otp_version}"
    patch -p1 -f -F 0 < ../limits.patch

    set -- "--prefix=$prefix" --without-javac --without-wx --without-odbc \
      --without-debugger --without-observer --without-et
    if [ -n "$openssl" ]; then
      [ -f "$openssl/include/openssl/ssl.h" ] || fail "No OpenSSL headers under $openssl."
      set -- "$@" "--with-ssl=$openssl"
    fi
    ./configure "$@"
    make -j "$jobs"
    make DESTDIR="$workdir/stage" install
    [ ! -e "$prefix" ] || fail "Another installation created $prefix."
    mv "$workdir/stage$prefix" "$prefix"
  )
fi

verify_otp "$prefix" || fail "OTP installed at $prefix did not pass verification."
mise link "$mise_version" "$prefix"
printf '%s\n' "Run 'mise install' to install the pinned Elixir version."
