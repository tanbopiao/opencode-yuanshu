#!/bin/bash
# 从上游同步 OpenCode 新版本到元枢适配分支
# 用法: ./sync-upstream.sh <上游tag，如 v2.5.0>
set -e
UPSTREAM="https://github.com/anomalyco/opencode.git"
TAG="$1"
[ -z "$TAG" ] && { echo "用法: $0 <上游tag>"; exit 1; }
git fetch "$UPSTREAM" "refs/tags/$TAG:refs/tags/$TAG"
git merge --no-ff "$TAG" -m "合并上游 $TAG（保留元枢适配层）"
echo "合并完成。请验证: opencode models | grep yuanshu && opencode run -m yuanshu/yuanshu ping"
