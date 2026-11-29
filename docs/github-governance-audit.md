# AlphaFDE GitHub 仓库治理与对标 herdrdev 行动清单

> 实证基准：`gh` 直读 `herdrdev/herdr`、`herdrdev/herdr-app`、`herdrdev/herdr-core` 与 `AlphaFDE` 名下全部 173 个仓库（96 公开 / 77 私有 / 66 fork），数据截至 2026-11-29。
> 变更前的账号与仓库元数据快照见 [`github-metadata-backup-20261129.json`](./github-metadata-backup-20261129.json)。
> 本文所有结论都来自 API 实测，凡与旧认知不符处均以实测为准。

---

## 摘要

- **门面重构**：`AlphaFDE/alphafde` 已按 herdrdev 的克制风格重写，去掉了旧域名死链、打字机跑马灯、像素 GIF、彩色徽章与第三方仓库冒充主项目的表格；新增单色几何 Logo、双语（简中 / English）、三层产品矩阵与 `PRODUCTS.md`。
- **账号整洁度**：66 个上游 fork 中，63 个为零本地改动（可用脚本清理），2 个有自有提交（`cognee-community`、`onnxscript`），1 个与上游历史无共同祖先（`eliza`）。`OpenChatCut`、`ha7ch-school` 为参与贡献类，建议保留。
- **待主人决策**：置顶 6 仓替换、61 个纯 fork 是否清理、`markitdown` 空仓处置、`alpha-gtm` PR #1 处置、以及「清理个人号」还是「新建 Organization」的品牌路径。

---

## 一、Pinned 仓库替换建议

### 现状（GraphQL `user.pinnedItems` 实测）

| # | 仓库 | 归属 | 类型 |
| :-- | :--- | :--- | :--- |
| 1 | `0xsline/OpenChatCut` | 第三方（既有贡献，已转移到上游） | 非 AlphaFDE 自有 |
| 2 | `AlphaFDE/antigravity-agent-protocol` | 自有 | 旗舰协议 |
| 3 | `HA7CH/ha7ch-school` | 第三方（合作/贡献） | 非 AlphaFDE 自有 |

当前 3 个置顶里有 2 个是第三方仓库，没有一个 C 端产品或网关代表，无法体现产品矩阵。

### 推荐置顶 6 仓（全部 AlphaFDE 自有，覆盖三层矩阵）

| # | 仓库 | 所属层 | 推荐理由 |
| :-- | :--- | :--- | :--- |
| 1 | [`antigravity-agent-protocol`](https://github.com/AlphaFDE/antigravity-agent-protocol) | 开源底座 | 旗舰工程协议，对标 `herdr-core` 的规范型仓库 |
| 2 | [`dumate2api`](https://github.com/AlphaFDE/dumate2api) | 开源网关 | 网关矩阵里 Stars 最高（11），2API 入口最直观 |
| 3 | [`agy2api`](https://github.com/AlphaFDE/agy2api) | 开源网关 | 多账号池 + Responses API，与 dumate 形成网关双样本 |
| 4 | [`watcha-wechat-miniapp`](https://github.com/AlphaFDE/watcha-wechat-miniapp) | C 端 | 真实上架的微信小程序，C 端代表 |
| 5 | [`mcvibe`](https://github.com/AlphaFDE/mcvibe) | C 端 | 有在线 Demo，基于 MCP 的消费级产品 |
| 6 | [`suks-suzhou-inspectai`](https://github.com/AlphaFDE/suks-suzhou-inspectai) | 企业 | 工业质检引擎，体现 FDE 行业套件 |

> 备选（若更想突出编排内核与电商套件）：`genai-open-agent`、`coze-skills-agent`、`minimax-abab-drama`。

### 如何生效

- GitHub 的置顶**只能通过网页端操作**：进入 `https://github.com/AlphaFDE` → 右上 **Customize your pins** → 勾选上述 6 个仓库 → Save。没有公开且稳定的 GraphQL/REST mutation 可直接改 pinned（`pinIssue` 只针对 Issue），因此本项需主人一键勾选。
- 变更后可用只读 GraphQL 复核：
  ```bash
  gh api graphql -f query='{ user(login:"AlphaFDE"){ pinnedItems(first:6,types:REPOSITORY){ nodes{ ... on Repository { nameWithOwner } } } } }'
  ```

---

## 二、上游 Fork 分级清单

统计口径：以每个 fork 默认分支相对其上游的 `compare` 结果（`ahead_by`）为准。

| 级别 | 数量 | 含义 | 建议 |
| :--- | :-- | :--- | :--- |
| A · 零本地改动纯 fork | 63 | `ahead_by = 0` | 确认后可清理（见下方脚本） |
| B · 有自有提交 | 2 | `ahead_by > 0` | 保留，人工确认价值 |
| C · 历史分叉（无共同祖先） | 1 | `compare` 返回无共同祖先 | 保留或人工判断 |
| 参与贡献类 | 2 | `OpenChatCut`、`ha7ch-school` | 保留 |

### B 级：有自有提交（保留）

| 仓库 | ahead_by | behind_by | 上游 | 说明 |
| :--- | --: | --: | :--- | :--- |
| `cognee-community` | 1 | 246 | `topoteretes/cognee-community` | 有 1 条自有提交，保留 |
| `onnxscript` | 1043 | 0 | `shubhambhokare1/onnx-script` | 提交数异常偏高，疑为上游仓库改名/迁移导致历史口径差异，**保留并人工确认**，不要纳入自动清理 |

### C 级：历史分叉（保留，人工判断）

| 仓库 | 上游 | 说明 |
| :--- | :--- | :--- |
| `eliza` | `elizaOS/eliza` | 默认分支 `develop` 与上游无共同祖先，可能已重度改造或上游重写历史，**不要自动删除** |

### 参与贡献类（保留）

- `OpenChatCut`：既有置顶项，任务标注为主人参与贡献的仓库；本地默认分支与上游一致（`ahead_by = 0`），但作为贡献记录保留。
- `ha7ch-school`：合作/参与类仓库，保留。

### A 级：63 个零本地改动纯 fork

<details>
<summary>展开完整清单（其中 OpenChatCut、ha7ch-school 虽 ahead=0 但按贡献类保留，实际可清理 61 个）</summary>

```
BentoML, ComfyUI, ComfyUI_frontend, Gymnasium, Nomi, OpenChatCut,
accelerate, agents, agno, aider, andrej-karpathy-skills, anthropic-sdk-python,
browser-use, camel, chainlit, chroma, cline, codex-action, content-core, continue,
crewAI, diffusers, evals, fastmcp, firecrawl, firecrawl-mcp-server, flax, goose,
graphrag, guidance, ha7ch-school, haystack, huggingface_hub, jan, kornia, langchain,
langflow, lightning-thunder, litData, litellm, litgpt, llama_index, logfire,
markitdown-1, marvin, mem0, n8n, ollama, omi, open-notebook, open-webui,
openai-agents-js, peft, phoenix, python-sdk, pytorch-lightning, qdrant-client,
semantic-kernel, smolagents, tokenizers, vllm, wandb, weaviate
```

</details>

### 清理脚本（默认只打印，`--confirm` 才执行）

[`scripts/cleanup-forks.sh`](../scripts/cleanup-forks.sh) 已内置上述 61 个候选，并在删除前对每个仓库**二次校验** `fork == true` 且 `ahead_by == 0`，任何不满足即跳过；`OpenChatCut`、`ha7ch-school`、`cognee-community`、`onnxscript`、`eliza` 列入保护名单，永不删除。

```bash
cd alphafde
./scripts/cleanup-forks.sh              # DRY RUN，只打印
./scripts/cleanup-forks.sh --confirm    # 真正删除（不可逆，需主人明确授权）
```

> 本次治理**未执行**任何删除；清理需主人确认后再跑 `--confirm`。

---

## 三、异常自有仓库体检

| 仓库 | 实测状态 | 建议 |
| :--- | :--- | :--- |
| `AlphaFDE/alphaFDE-CN` | **并非空 README**：main 上有一份完整的《AlphaFDE 中文业务全景》（约 8KB，含六大改造管线、三铁律、交付标准）。旧认知「空 README」与实测不符。 | 保留为准业务详情页；如要收敛到 `alphafde` 一个门面，可将其正文迁入官网或 `PRODUCTS` 体系后归档。不建议直接归档丢失这页内容。 |
| `AlphaFDE/markitdown` | 自有仓库，`size = 0`、无描述、与 `markitdown-1` 同一秒创建 → 明显是误建的空仓。 | 建议删除这个空仓（需主人确认）；`markitdown-1` 才是 `microsoft/markitdown` 的真实 fork。 |
| `AlphaFDE/markitdown-1` | 微软上游的纯 fork（`ahead=0`），属 A 级。 | 若不需要，随纯 fork 一起清理；否则保留。 |
| `AlphaFDE/alpha-gtm` | 自有 Go 项目；PR [#1](https://github.com/AlphaFDE/alpha-gtm/pull/1)「去 AI 腔文案 + 路由统一」**OPEN**，`mergeable = CONFLICTING`（DIRTY），CI 两个 job（Go 编译与静态检查、前端构建与测试）均 **FAILURE**。 | 先 rebase 到 main 解决冲突、修复 CI，再评审合并；若已过时则关闭。属代码工作，建议交给 worker 处理，**不直接合并**。 |

### 「零个人杂项纯品牌门面」的两条路径

| 维度 | 路径 A：清理个人号 fork | 路径 B：新建独立 GitHub Organization |
| :--- | :--- | :--- |
| 做法 | 在 `AlphaFDE` 个人号下删除 61 个纯 fork，保留贡献仓与自有产品 | 新建 `AlphaFDE-org` 之类的 Organization，把核心矩阵迁入，个人号只留参与贡献与个人项目 |
| 门面纯度 | 较高，但个人号仍会混有个人活动/贡献记录 | 最高，完全对标 `herdrdev` 的「纯组织门面」 |
| 迁移成本 | 低，脚本即可 | 高，需迁移仓库、转移 Issues/PR、更新链接与徽章、处理 Star 归属 |
| 权限与协作 | 单人为主 | 支持团队、团队权限、组织级 Profile README |
| 风险 | 个人 fork 与个人项目仍可见 | 仓库转移有重定向但不完美，需全面回归链接 |
| 适用 | 现在就想快速干净 | 有团队协作/品牌长期规划 |

> 建议：**先走路径 A**（低风险、立竿见影），把 Organization 作为后续品牌升级选项，由主人决定。

---

## 四、本次元数据治理

变更前快照已存 [`github-metadata-backup-20261129.json`](./github-metadata-backup-20261129.json)（含 `gh api user` 全量与 16 个目标仓库的 name / description / homepage / topics）。治理原则：

- 描述：一句话、平实，去掉 🚀/⚡ 等装饰性 Emoji 与营销腔。
- Homepage：无独立演示站的统一 `https://alphafde.cn`；已有真实在线地址的保留（McVibe）。
- Topics：自有公开仓库统一加 `alphafde`，再按品类补 `ai-agent`、`mcp`、`api-gateway` 等。
- 账号 `blog` 字段：目标为 `https://alphafde.cn`（见下方执行记录）。

### 执行结果（2026-11-29）

- **16 个自有仓库已更新成功**（15 公开 + `alpha-web` 私有）：`alphafde`、`antigravity-agent-protocol`、`agy2api`、`raccoon2api`、`dumate2api`、`qwenwork2api`、`watcha-wechat-miniapp`、`mcvibe`、`minimax-abab-drama`、`genai-open-agent`、`zhipu-autoglm-agent`、`coze-skills-agent`、`AlphaFDE-Studio`、`suks-suzhou-inspectai`、`alpha-gtm`、`alpha-web`。均通过 `gh repo edit --description --homepage` + `gh api -X PUT repos/.../topics` 完成。
- **账号 `blog` 字段 PATCH 失败**：`PATCH /user` 返回 HTTP 404，错误原文为
  `This API operation needs the "user" scope. To request it, run: gh auth refresh -h github.com -s user`。
  当前 token scopes 为 `delete_repo, gist, read:org, repo, workflow`，缺少 `user`。按要求**如实记录、未绕过**。恢复方式（二选一）：
  1. 主人执行 `gh auth refresh -h github.com -s user` 后重跑 `gh api -X PATCH user -f blog="https://alphafde.cn"`；
  2. 直接在 GitHub → Settings → Public profile → Website 填 `https://alphafde.cn`。
- 回滚：以 `github-metadata-backup-20261129.json` 中的旧值逐项 `gh repo edit` / `gh api -X PUT .../topics` 还原。

---

## 五、安全红线与回滚

- 本次治理**未执行**：`gh repo delete`、`gh repo archive`、任何 public/private 可见性变更、`git push --force`、未经批准的 PR 合并。
- 元数据可回滚：以 backup JSON 中的旧值逐项 `gh repo edit` / `gh api -X PUT .../topics` 还原。
- fork 清理脚本默认 DRY RUN，需 `--confirm`，且二次校验，删除不可逆。

---

## 附：复核命令

```bash
# 仓库概览
gh repo list AlphaFDE --limit 200

# 置顶（只读）
gh api graphql -f query='{ user(login:"AlphaFDE"){ pinnedItems(first:6,types:REPOSITORY){ nodes{ ... on Repository { nameWithOwner } } } } }'

# 单个 fork 是否有自有提交
gh api "repos/<parent>/compare/<branch>...AlphaFDE:<branch>" --jq '{ahead_by,behind_by}'

# 元数据
gh api repos/AlphaFDE/<repo> --jq '{description,homepage,topics}'
```