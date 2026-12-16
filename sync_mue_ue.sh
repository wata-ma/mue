#!/bin/sh
set -eu

prefix=unreal/MUE_UE
repository=https://github.com/wata-ma/MUE_UE.git
branch=main

fail() {
    printf 'Error: %s\n' "$*" >&2
    exit 1
}

git symbolic-ref --quiet HEAD >/dev/null || fail 'Check out a branch before syncing MUE_UE.'
git cat-file -e "HEAD:$prefix/MUE_UE.uplugin" 2>/dev/null || fail 'The MUE_UE subtree is not present on this branch.'
status=$(git status --porcelain -unormal) || fail 'Could not check the working tree.'
[ -z "$status" ] || fail 'Commit or stash your changes before syncing MUE_UE.'

# Read the previous upstream revision from the subtree squash history.
squashes=$(git log --grep="^git-subtree-dir: $prefix/*$" --format=%H HEAD) || fail 'Could not read subtree history.'
old=
for commit in $squashes; do
    old=$(git show -s --format='%(trailers:key=git-subtree-split,valueonly)' "$commit") || fail 'Could not read subtree metadata.'
    [ -z "$old" ] || break
done
[ -n "$old" ] || fail 'Could not find the previous MUE_UE subtree revision.'

printf 'Syncing MUE_UE from %s...\n' "$branch"
git fetch "$repository" "$branch" || fail 'Could not fetch MUE_UE.'
new=$(git rev-parse --verify 'FETCH_HEAD^{commit}') || fail 'Could not resolve the fetched revision.'
if [ "$old" = "$new" ]; then
    printf 'Subtree is already at commit %s.\n' "$new"
    exit 0
fi

git merge-base --is-ancestor "$old" "$new" || fail 'The previous MUE_UE revision is missing or is not an ancestor of the fetched revision.'
count=$(git rev-list --count "$old..$new") || fail 'Could not count upstream commits.'
if [ "$count" -eq 1 ]; then
    upstream=$(git -c i18n.logOutputEncoding=UTF-8 log -1 --format=%B "$new") || fail 'Could not read the upstream commit message.'
    message="UE: $upstream"
else
    upstream=$(git -c i18n.logOutputEncoding=UTF-8 log --reverse --format='%h %s%n%b' "$old..$new") || fail 'Could not read upstream commit messages.'
    message="UE: sync $count commits

$upstream"
fi

git -c i18n.commitEncoding=UTF-8 subtree merge --prefix="$prefix" --squash --message="$message" "$new" || fail 'MUE_UE sync failed. Check the Git output and status.'
printf '%s\n' 'MUE_UE sync complete. No changes have been pushed.'
