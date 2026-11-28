# AlphaFDE 产品矩阵

本文件完整收录 AlphaFDE 的产品矩阵，按三层组织：面向个人与创作者的 C 端应用、可复用的开源智能体协议与本地网关、以及面向企业的行业套件与驻场交付。每项以真实仓库或线上产品为准；私有产品只标注形态与状态，不公开敏感信息。

- 官网：[alphafde.cn](https://alphafde.cn)
- GitHub：[github.com/AlphaFDE](https://github.com/AlphaFDE)
- 业务全景与交付标准：[AlphaFDE/alphaFDE-CN](https://github.com/AlphaFDE/alphaFDE-CN)

状态图例：`开源` 公开仓库可直接取用 · `桌面端` 本地桌面应用 · `小程序` 微信小程序 · `Web` 在线页面 · `私有` 内部产品（不公开源码） · `服务` 驻场交付。

---

## 一、Consumer & Creator Apps —— C 端与创作者产品

面向个人用户的创作、阅读、记录与互动产品。

| 产品 | 定位 | 技术栈 | 状态 | 入口 |
| :--- | :--- | :--- | :--- | :--- |
| **Alpha Studio** | AI 视觉生成与个人形象工作台：多路并发生成、模板资产库与记忆引擎 | 桌面端 | 私有 · 桌面端 | — |
| **Alpha Nexus** | 本地优先的 AI 社媒多账号与内容发布工作台 | Go + Electron | 私有 · 桌面端 | — |
| **Watcha MiniApp** | 观猹 AI 一页纸快读与日程断舍离，主包 130KB 秒开、断网离线兜底（微信小程序开发大赛） | 微信小程序 | 开源 · 小程序 | [watcha-wechat-miniapp](https://github.com/AlphaFDE/watcha-wechat-miniapp) |
| **McVibe** | 基于麦当劳官方 MCP 的像素风个人生活足迹与用量数据看板 | MCP · Web | 开源 · Web | [mcvibe](https://github.com/AlphaFDE/mcvibe) · [在线 Demo](https://alphaxiaoteng.github.io/mcvibe/) |
| **Immersive Drama Agent** | 状态机四投影防人格飘移 + 情绪 TTS 闭环的互动叙事智能体（MiniMax abab 7 商业应用大赛） | Python · TTS | 开源 · Python | [minimax-abab-drama](https://github.com/AlphaFDE/minimax-abab-drama) |
| **Cyber FengShui / Web Labs** | 轻量 C 端互动体验与创意实验：代码风水罗盘、午夜值班等 | Web | 开源 · Web | [code-feng-shui](https://github.com/AlphaFDE/code-feng-shui) · [midnight-duty](https://github.com/AlphaFDE/midnight-duty) |

---

## 二、Open Runtime & Gateways —— 开源智能体协议与本地网关

可独立运行、可复用的底层能力，也可作为企业交付的底座。

| 项目 | 定位 | 技术栈 | 状态 | 入口 |
| :--- | :--- | :--- | :--- | :--- |
| **Antigravity Agent Protocol** | 生产级多智能体工程规范：上下文纯净、防漂移、红队审计、双击熔断与 TDD 验证 | Spec / 文档 | 开源 | [antigravity-agent-protocol](https://github.com/AlphaFDE/antigravity-agent-protocol) |
| **2API Local Gateway Suite** | 把桌面客户端与多账号池转为标准 OpenAI / Responses API 的本地网关矩阵 | Python / JS | 开源 | [agy2api](https://github.com/AlphaFDE/agy2api) · [raccoon2api](https://github.com/AlphaFDE/raccoon2api) · [dumate2api](https://github.com/AlphaFDE/dumate2api) · [qwenwork2api](https://github.com/AlphaFDE/qwenwork2api) |
| **GenAI Open Agent** | 零依赖、纯标准库的波次 DAG 多智能体编排内核 | Python | 开源 | [genai-open-agent](https://github.com/AlphaFDE/genai-open-agent) |
| **AutoGLM Agent** | 端侧自愈智能体：多通道定位、Watchdog 自愈与轨迹存证 | Python | 开源 | [zhipu-autoglm-agent](https://github.com/AlphaFDE/zhipu-autoglm-agent) |

**2API Local Gateway Suite** 各成员：

- [agy2api](https://github.com/AlphaFDE/agy2api) — Antigravity 高可用多账号池与 OpenAI / Responses API 网关。
- [raccoon2api](https://github.com/AlphaFDE/raccoon2api) — 商汤小浣熊（SenseNova Raccoon）桌面客户端转 OpenAI 兼容代理。
- [dumate2api](https://github.com/AlphaFDE/dumate2api) — 百度千帆搭子（DuMate）转 OpenAI 兼容代理，个人版与企业版双模。
- [qwenwork2api](https://github.com/AlphaFDE/qwenwork2api) — 阿里千问办公（QwenWork）转 OpenAI 兼容代理。

---

## 三、Enterprise Suites & FDE —— 企业行业套件与现场工程交付

面向企业客户：驻场交付的定制智能体与业务系统，以及可复用的行业套件。

| 项目 | 定位 | 技术栈 | 状态 | 入口 |
| :--- | :--- | :--- | :--- | :--- |
| **AlphaFDE 驻场工程交付** | 工程师驻场定制智能体与业务系统，交付完整源码 + 私有化部署，数据与算力留在客户侧 | 交付服务 | 服务 | [alphafde.cn](https://alphafde.cn) |
| **alpha-gtm** | 湖州冠英出海 GTM Harness：内容生产与线索闭环，一人运营 30 国账号 | Go | 开源 · 后端套件 | [alpha-gtm](https://github.com/AlphaFDE/alpha-gtm) |
| **coze-skills-agent** | 电商提效插件套件：广告法合规审查 / 差评归因 / 英文回复，离线规则引擎 | Python | 开源 · 插件套件 | [coze-skills-agent](https://github.com/AlphaFDE/coze-skills-agent) |
| **AlphaFDE-Studio** | 云谷政策雷达：政策智能匹配与企业服务（AlphaFDE T-JFG7） | Web | 开源 · Web | [AlphaFDE-Studio](https://github.com/AlphaFDE/AlphaFDE-Studio) |
| **SUKS InspectAI** | 长三角工业表面缺陷纯 CPU 亚秒级三通道质检引擎（苏客松 2026） | Python | 开源 · 质检引擎 | [suks-suzhou-inspectai](https://github.com/AlphaFDE/suks-suzhou-inspectai) |

---

## 元数据约定

- 所有自有公开仓库统一使用 `alphafde` topic，便于聚合。
- 描述保持一句话、平实，不使用装饰性 Emoji。
- 无独立演示站的仓库，`homepage` 统一为 [https://alphafde.cn](https://alphafde.cn)；已有真实在线地址的保留原地址（如 McVibe）。
- 私有产品（Alpha Studio、Alpha Nexus）不设公开仓库入口，仅在矩阵中标注形态与状态。