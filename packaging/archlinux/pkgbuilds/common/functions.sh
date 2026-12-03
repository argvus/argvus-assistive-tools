#!/usr/bin/env bash
# shellcheck shell=bash
# shellcheck disable=SC2154
# srcdir, pkgdir, pkgname, and pkgver are supplied by makepkg.

# GitHub source archives use <repository>-v<version> as their top-level
# directory, while the local builder creates <pkgname>-<pkgver>. Normalize
# both forms before check() and package() run.
arch_normalize_source_tree() {
	local expected="${srcdir}/${pkgname}-${pkgver}"
	local -a roots=()

	while IFS= read -r -d '' root; do
		roots+=("$root")
	done < <(find "$srcdir" -mindepth 1 -maxdepth 1 -type d -print0)

	if (( ${#roots[@]} != 1 )); then
		printf 'error: expected exactly one extracted source directory in %s\n' "$srcdir" >&2
		return 1
	fi

	if [[ "${roots[0]}" != "$expected" ]]; then
		[[ ! -e "$expected" ]] || {
			printf 'error: source destination already exists: %s\n' "$expected" >&2
			return 1
		}
		mv -- "${roots[0]}" "$expected"
	fi
}

arch_check_assistive_payload() {
  test -s "${srcdir}/${pkgname}-${pkgver}/packaging/archlinux/src/usr/share/argvus/assistive-tools/keybindings.json"
}

arch_package_assistive_payload() {
  cp -a "${srcdir}/${pkgname}-${pkgver}/packaging/archlinux/src/." "$pkgdir/" || return 1
	install -Dm644 "${srcdir}/ggml-base-q5_1.bin" \
		"${pkgdir}/usr/share/argvus/assistive-tools/models/ggml-base.bin" || return 1
	install -Dm644 "${srcdir}/WHISPER-MODEL-LICENSE" \
		"${pkgdir}/usr/share/licenses/${pkgname}/WHISPER-MODEL-LICENSE" || return 1

  install -Dm644 "${srcdir}/${pkgname}-${pkgver}/LICENSE" "${pkgdir}/usr/share/licenses/${pkgname}/LICENSE"
}
