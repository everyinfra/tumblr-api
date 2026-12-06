#!/usr/bin/env bash
# Tumblr API 的 curl 示例：所有能力都发到同一个地址，只换 action 和 params。
# curl examples for the Tumblr API: every capability uses the same URL; only action and params change.
#
#   export EVERYINFRA_API_KEY=<your API key>
#   bash examples/curl.sh tag photography          # 标签名 / a tag
#   bash examples/curl.sh profile "<blog name>"    # 博客短名 / a blog name
#   bash examples/curl.sh user_posts "<blog name>"
set -euo pipefail
: "${EVERYINFRA_API_KEY:?Set EVERYINFRA_API_KEY first: https://everyinfra.com/docs#quickstart}"
action=${1:?"usage: bash examples/curl.sh <tag|profile|user_posts> <value>"}
value=${2:?"value: a tag or a blog name"}

case "$action" in
  tag)                  params="{\"tag\":\"$value\"}" ;;
  profile | user_posts) params="{\"username\":\"$value\"}" ;;
  *) echo "unknown action: $action (use tag, profile or user_posts)" >&2; exit 2 ;;
esac

curl -sS -X POST https://api.everyinfra.com/api/v1/social \
  -H "Authorization: Bearer $EVERYINFRA_API_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"platform\":\"tumblr\",\"action\":\"$action\",\"params\":$params}"
echo
