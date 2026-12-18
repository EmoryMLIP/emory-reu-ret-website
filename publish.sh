#!/bin/bash
# Build the site and make the web directory on the server identical to it.
# Files on the server that are not part of the site are deleted, so read the
# listing before typing "yes".
#
# The destination is read from .publish.env, which is not in the repository
# because the repository is public. See "Publish" in README.md.

set -euo pipefail
cd "$(dirname "$0")"

if [ -f .publish.env ]; then source ./.publish.env; fi
user=${PUBLISH_USER:?Set PUBLISH_USER in .publish.env}
host=${PUBLISH_HOST:?Set PUBLISH_HOST in .publish.env}
dir=${PUBLISH_DIR:?Set PUBLISH_DIR in .publish.env}
target="$user@$host:${dir%/}/"

# Remove the old build first: hugo leaves files of deleted pages in public/.
rm -rf public
hugo --gc --minify

# An incomplete build would delete the live site, so check it before any sync.
for page in index.html apply/index.html people/index.html projects/index.html; do
  if [ ! -s "public/$page" ]; then
    echo "Build is incomplete: public/$page is missing or empty. Nothing was published." >&2
    exit 1
  fi
done

# -r without -p, -g, -o, -t leaves permissions, groups and times on the server
# alone; setting them fails for anyone who does not own the files.
# --checksum lists only real changes, because every build has new file times.
# .htaccess is server configuration, not part of the site.
sync=(rsync -r --checksum --delete --exclude=.htaccess)

echo "Changes to $target"
listing=$("${sync[@]}" --dry-run --itemize-changes public/ "$target")
# Lines starting with "." are files whose content is unchanged.
changes=$(grep -v '^\.' <<< "$listing" || true)
if [ -z "$changes" ]; then
  echo "None. The server is up to date."
  exit 0
fi
echo "$changes"
echo "Files and folders to delete: $(grep -c '^\*deleting' <<< "$changes" || true)"

read -r -p 'Type "yes" to publish: ' answer || true
if [ "$answer" != "yes" ]; then
  echo "Cancelled. Nothing was published."
  exit 1
fi

"${sync[@]}" public/ "$target"
echo "Published. Check https://www.math.emory.edu/site/cmds-reuret/"
