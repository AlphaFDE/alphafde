#!/usr/bin/env bash
#
# cleanup-forks.sh — 清理 AlphaFDE 账号下「零本地改动」的上游 fork
#
# 默认 DRY RUN：只打印将要删除的仓库，不执行任何删除。
# 必须显式传 --confirm 才会真正调用 `gh repo delete`。
# 每个仓库在删除前都会再次用 GitHub API 校验：
#   - fork == true
#   - 默认分支相对上游 fork 的 ahead_by == 0（无自有提交）
# 任何一项不满足就跳过，绝不会删除自有仓库。
#
# 依据：docs/github-governance-audit.md。删除不可逆，请先审阅列表、
# 并先用 `gh repo list AlphaFDE --limit 200` 复核。
#
# 用法：
#   ./scripts/cleanup-forks.sh                 # dry run
#   ./scripts/cleanup-forks.sh --confirm       # 真正删除
#
# 安全红线：绝不删除 KEEP 列表中的仓库（参与贡献 / 有自有提交 / 历史分叉）。

set -u

OWNER="AlphaFDE"
CONFIRM=0
for arg in "$@"; do
  case "$arg" in
    --confirm) CONFIRM=1 ;;
    -h|--help)
      sed -n '2,30p' "$0" | sed 's/^# \{0,1\}//'
      exit 0 ;;
    *)
      echo "未知参数: $arg（仅支持 --confirm）" >&2
      exit 2 ;;
  esac
done

if ! command -v gh >/dev/null 2>&1; then
  echo "缺少 gh，请先安装 GitHub CLI" >&2
  exit 1
fi

# 受保护：参与贡献 / 有自有提交 / 历史分叉，任何情况下都不删。
KEEP=(
  OpenChatCut
  ha7ch-school
  cognee-community
  onnxscript
  eliza
)

# 零本地改动、可清理的上游 fork（由 ahead_by=0 的对比结果生成）。
PURE_FORKS=(
  BentoML
  ComfyUI
  ComfyUI_frontend
  Gymnasium
  Nomi
  accelerate
  agents
  agno
  aider
  andrej-karpathy-skills
  anthropic-sdk-python
  browser-use
  camel
  chainlit
  chroma
  cline
  codex-action
  content-core
  continue
  crewAI
  diffusers
  evals
  fastmcp
  firecrawl
  firecrawl-mcp-server
  flax
  goose
  graphrag
  guidance
  haystack
  huggingface_hub
  jan
  kornia
  langchain
  langflow
  lightning-thunder
  litData
  litellm
  litgpt
  llama_index
  logfire
  markitdown-1
  marvin
  mem0
  n8n
  ollama
  omi
  open-notebook
  open-webui
  openai-agents-js
  peft
  phoenix
  python-sdk
  pytorch-lightning
  qdrant-client
  semantic-kernel
  smolagents
  tokenizers
  vllm
  wandb
  weaviate
)

in_keep() {
  local name="$1" k
  for k in "${KEEP[@]}"; do
    [ "$k" = "$name" ] && return 0
  done
  return 1
}

delete_count=0
skip_count=0

echo "模式: $([ "$CONFIRM" -eq 1 ] && echo '删除 (--confirm)' || echo 'DRY RUN（不删除）')"
echo "候选数量: ${#PURE_FORKS[@]}"
echo "----------------------------------------"

for name in "${PURE_FORKS[@]}"; do
  if in_keep "$name"; then
    echo "SKIP  $name  （受保护）"
    skip_count=$((skip_count + 1))
    continue
  fi

  # 二次校验：确认仍是 fork。
  is_fork=$(gh api "repos/$OWNER/$name" --jq '.fork' 2>/dev/null)
  if [ "$is_fork" != "true" ]; then
    echo "SKIP  $name  （不是 fork 或无法读取，已跳过）"
    skip_count=$((skip_count + 1))
    continue
  fi

  # 二次校验：默认分支相对上游无自有提交。
  parent=$(gh api "repos/$OWNER/$name" --jq '.parent.full_name // empty' 2>/dev/null)
  branch=$(gh api "repos/$OWNER/$name" --jq '.default_branch // empty' 2>/dev/null)
  ahead=""
  if [ -n "$parent" ] && [ -n "$branch" ]; then
    ahead=$(gh api "repos/$parent/compare/$branch...$OWNER:$branch" --jq '.ahead_by' 2>/dev/null)
  fi

  if [ "$ahead" != "0" ]; then
    echo "SKIP  $name  （ahead_by=${ahead:-未知}，可能有自有提交，已跳过）"
    skip_count=$((skip_count + 1))
    continue
  fi

  if [ "$CONFIRM" -eq 1 ]; then
    echo "DELETE $name ..."
    if gh repo delete "$OWNER/$name" --yes; then
      delete_count=$((delete_count + 1))
    else
      echo "  ! 删除失败: $name" >&2
      skip_count=$((skip_count + 1))
    fi
  else
    echo "WILL DELETE  $name"
    delete_count=$((delete_count + 1))
  fi
done

echo "----------------------------------------"
echo "$([ "$CONFIRM" -eq 1 ] && echo '已删除' || echo '将删除') $delete_count 个，跳过 $skip_count 个。"
[ "$CONFIRM" -eq 1 ] || echo "这是 DRY RUN。确认无误后加 --confirm 执行。"