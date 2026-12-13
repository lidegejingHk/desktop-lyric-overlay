#!/bin/zsh
set -euo pipefail

# Packages site/ plus appcast.xml and deploys the public download page to
# Cloudflare Pages. Local wrangler OAuth credentials stay on this machine;
# no token or signing material is read, printed, or uploaded.
#
# Usage:
#   ./scripts/publish-site.sh            # verify, stage, deploy
#   ./scripts/publish-site.sh --dry-run  # verify and stage only

root="$(cd -- "$(dirname -- "$0")/.." && pwd -P)"
cd "$root"

project="desktop-lyric-overlay"
site_url="https://$project.pages.dev"
mode="${1:-deploy}"

[[ -f site/config.json ]] || { print -u2 "missing site/config.json"; exit 1 }
version="$(python3 -c 'import json;print(json.load(open("site/config.json"))["version"])')"
expected_size="$(python3 -c 'import json;print(json.load(open("site/config.json"))["size"])')"
expected_sha="$(python3 -c 'import json;print(json.load(open("site/config.json"))["sha256"])')"
zip_path="site/downloads/DesktopLyricOverlay-v$version-macos-arm64.zip"

[[ -f "$zip_path" ]] || { print -u2 "missing $zip_path; run prepare-release.sh first"; exit 1 }
actual_size="$(stat -f%z "$zip_path")"
actual_sha="$(shasum -a 256 "$zip_path" | awk '{print $1}')"
[[ "$expected_size" == "$actual_size" ]] || {
  print -u2 "size mismatch: config=$expected_size zip=$actual_size"
  exit 1
}
[[ "$expected_sha" == "$actual_sha" ]] || {
  print -u2 "sha256 mismatch: config=$expected_sha zip=$actual_sha"
  exit 1
}

[[ -f appcast.xml ]] || { print -u2 "missing appcast.xml"; exit 1 }
grep -q "<sparkle:shortVersionString>$version</sparkle:shortVersionString>" appcast.xml || {
  print -u2 "appcast.xml does not advertise $version; run prepare-release.sh"
  exit 1
}
grep -q "https://$project.pages.dev/downloads/" appcast.xml || {
  print -u2 "appcast enclosure is not the $project mirror; run prepare-release.sh with SITE_BASE_URL"
  exit 1
}

for f in site/robots.txt site/sitemap.xml site/llms.txt; do
  [[ -f "$f" ]] || { print -u2 "missing $f"; exit 1; }
done
grep -q "Sitemap: https://$project.pages.dev/sitemap.xml" site/robots.txt || {
  print -u2 "robots.txt sitemap URL mismatch"
  exit 1
}

staging="$(mktemp -d "${TMPDIR:-/tmp}/lyric-overlay-site.XXXXXX")"
trap 'rm -rf "$staging"' EXIT
cp -R site/index.html site/config.json site/assets site/downloads site/robots.txt site/sitemap.xml site/llms.txt "$staging"/
cp appcast.xml "$staging"/
rm -f "$staging/downloads/.gitkeep"

print "staged $version ($actual_size bytes, sha256 $actual_sha)"
find "$staging" -type f | sed "s#$staging/##" | sort

if [[ "$mode" == "--dry-run" ]]; then
  print "\nDry run: not deploying. Publish with ./scripts/publish-site.sh"
  exit 0
fi

# Run inside the staging directory so wrangler's local .wrangler cache never
# lands in the repository.
(
  cd "$staging"
  npx --yes wrangler@latest pages deploy . \
    --project-name "$project" --branch main --commit-dirty=true
)

print "\nDeployed. Verify:"
print "  page:   $site_url/"
print "  config: $site_url/config.json"
print "  feed:   $site_url/appcast.xml"
print "  zip:    $site_url/downloads/$(basename "$zip_path")"
print "\nBackup mirror (optional): commit the same files to"
print "  lidegejingHk/desktop-lyric-overlay-page (GitHub Pages, github.io)."
