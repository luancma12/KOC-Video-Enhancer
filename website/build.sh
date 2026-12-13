#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage: website/build.sh [output directory]

Builds the website into the output directory, website/dist by default. The
download section links to the macOS and Windows downloads and the Linux
archive, Debian package, Flatpak bundle and AppImage of the latest GitHub
release, read with the GitHub command line tool. A download that the release does not have
links to the releases page instead.
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

website="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
root="$(dirname "$website")"
out="${1:-$website/dist}"
repository="${GITHUB_REPOSITORY:-spydon/open_video_enhancer}"

releases="https://github.com/$repository/releases"
version=""
date=""
date_text=""
platforms=(macos windows linux deb flatpak appimage)
suffixes=(-macos.dmg -windows-x64-setup.exe -linux-x64.tar.gz -linux-amd64.deb -linux-x64.flatpak -x86_64.AppImage)
urls=("$releases" "$releases" "$releases" "$releases" "$releases" "$releases")
sizes=("" "" "" "" "" "")

if release="$(gh api "repos/$repository/releases/latest" 2>/dev/null)"; then
  for index in "${!platforms[@]}"; do
    asset="$(jq -c --arg suffix "${suffixes[$index]}" \
      '[.assets[] | select(.name | endswith($suffix))][0] // empty' <<<"$release")"
    if [[ -n "$asset" ]]; then
      version="$(jq -r '.tag_name | sub("\\+.*$"; "")' <<<"$release")"
      urls[index]="$(jq -r '.browser_download_url' <<<"$asset")"
      sizes[index]="$(jq -r '.size / 1048576 | round' <<<"$asset") MB"
    fi
  done
  if [[ -n "$version" ]]; then
    date="$(jq -r '.published_at[0:10]' <<<"$release")"
    date_text="$(jq -r '.published_at | fromdateiso8601 | strftime("%d %B %Y")' <<<"$release" | sed 's/^0//')"
  fi
fi

rm -rf "$out"
mkdir -p "$out"

cp "$website/style.css" "$website/compare.js" "$website/language.js" "$website/_headers" "$website/privacy.txt" "$out/"
cp "$root/media/icon.png" "$root/media/screenshot.jpg" "$out/"
cp "$website/media/comparison.mp4" "$website/media/comparison.jpg" "$out/"

# The placeholders that are the same in every language.
vars="$(jq -n --arg repository "$repository" --arg version "$version" \
  --arg date "$date" --arg dateText "$date_text" \
  '{repository: $repository, version: $version, date: $date, dateText: $dateText}')"
for index in "${!platforms[@]}"; do
  vars="$(jq --arg url "${urls[index]}" --arg size "${sizes[index]}" \
    --arg platform "${platforms[index]}" \
    '. + {($platform + "_url"): $url, ($platform + "_size"): $size}' <<<"$vars")"
done

checksums=()
for asset in style.css compare.js language.js icon.png comparison.mp4 comparison.jpg; do
  checksums+=("$asset" "$(cksum <"$out/$asset" | cut -d ' ' -f 1)")
done

# English is at the root of the site and every other language in a folder
# of its own, such as /sv/.
for code in $(jq -r 'keys[]' "$website/i18n/languages.json"); do
  texts="$website/i18n/$code.json"
  app="$root/lib/l10n/app_${code//-/_}.arb"
  [[ -f "$texts" ]] || { echo "website/i18n/$code.json is missing" >&2; exit 1; }
  [[ -f "$app" ]] || { echo "lib/l10n/$(basename "$app") is missing" >&2; exit 1; }
  html="$(jq -rn -f "$website/render.jq" --arg lang "$code" \
    --rawfile html "$website/index.html" \
    --argjson texts "$(<"$texts")" --argjson english "$(<"$website/i18n/en.json")" \
    --argjson app "$(<"$app")" --argjson appEn "$(<"$root/lib/l10n/app_en.arb")" \
    --argjson all "$(<"$website/i18n/languages.json")" --argjson vars "$vars")"
  for ((index = 0; index < ${#checksums[@]}; index += 2)); do
    asset="${checksums[index]}"
    html="${html//=\"\/$asset\"/=\"\/$asset?v=${checksums[index + 1]}\"}"
  done
  page="$out/index.html"
  [[ "$code" == "en" ]] || page="$out/${code,,}/index.html"
  mkdir -p "$(dirname "$page")"
  printf '%s\n' "$html" >"$page"
done

echo "Built the website for ${version:-the coming release} into $out"
