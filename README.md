# AlphaFDE

<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.svg" />
    <img src="assets/logo.svg" alt="AlphaFDE" width="72" />
  </picture>
</p>

<p align="center">
  <a href="https://alphafde.cn">alphafde.cn</a> ·
  <a href="#products">products</a> ·
  <a href="#open-source">open-source</a> ·
  <a href="#articles">articles</a> ·
  <a href="#contact">contact</a>
</p>

<p align="center">
  简体中文 · <a href="README.en.md">English</a>
</p>

<p align="center">
  <a href="https://alphafde.cn"><img src="https://img.shields.io/static/v1?label=website&message=alphafde.cn&labelColor=333333&color=666666" alt="alphafde.cn" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0-666666?labelColor=333333" alt="Apache 2.0 license" /></a>
  <a href="https://github.com/AlphaFDE/antigravity-agent-protocol/stargazers"><img src="https://img.shields.io/github/stars/AlphaFDE/antigravity-agent-protocol?label=antigravity&labelColor=333333&color=666666&logo=github" alt="antigravity-agent-protocol stars" /></a>
  <a href="https://github.com/AlphaFDE/dumate2api/stargazers"><img src="https://img.shields.io/github/stars/AlphaFDE/dumate2api?label=dumate2api&labelColor=333333&color=666666&logo=github" alt="dumate2api stars" /></a>
  <a href="https://github.com/AlphaFDE/mcvibe/stargazers"><img src="https://img.shields.io/github/stars/AlphaFDE/mcvibe?label=mcvibe&labelColor=333333&color=666666&logo=github" alt="mcvibe stars" /></a>
</p>

---

AlphaFDE 是一家驻场交付 AI 的现场工程团队（Forward Deployed Engineer），总部杭州。工程师直接进入客户的电商、消费零售、出海品牌与制造产线，把智能体写进真实业务流程，交付完整源码与容器镜像，数据与算力留在客户自己的服务器上。

产品分三层：面向个人与创作者的 C 端应用、可复用的开源智能体协议与本地网关、以及面向企业的行业套件与驻场交付。全部以仓库与线上产品为准，不包装概念。

<a id="products"></a>

## 产品矩阵

### 一 · Consumer & Creator Apps —— C 端与创作者产品

面向个人用户的桌面端、小程序与互动 Web 应用。开源仓库直达，私有产品仅标注形态与状态。

| 产品 | 定位 | 形态 | 入口 |
| :--- | :--- | :--- | :--- |
| **Alpha Studio** | AI 视觉生成与个人形象工作台：多路并发生成、模板资产库与记忆引擎 | 桌面端 / 私有 | — |
| **Alpha Nexus** | 本地优先的 AI 社媒多账号与内容发布工作台（Go + Electron） | 桌面端 / 私有 | — |
| **Watcha MiniApp** | 观猹 AI 一页纸快读与日程断舍离，主包 130KB 秒开、断网离线兜底 | 微信小程序 | [watcha-wechat-miniapp](https://github.com/AlphaFDE/watcha-wechat-miniapp) |
| **McVibe** | 基于 MCP 协议的个人生活足迹与数据看板 | Web | [mcvibe](https://github.com/AlphaFDE/mcvibe) |
| **Immersive Drama Agent** | 状态机防人格飘移 + 情绪 TTS 的互动叙事智能体 | Python | [minimax-abab-drama](https://github.com/AlphaFDE/minimax-abab-drama) |
| **Cyber FengShui / Web Labs** | 轻量 C 端互动体验与创意实验 | Web | [code-feng-shui](https://github.com/AlphaFDE/code-feng-shui) · [midnight-duty](https://github.com/AlphaFDE/midnight-duty) |

### 二 · Open Runtime & Gateways —— 开源智能体协议与本地网关

可独立运行、可复用的底层：智能体工程协议、把桌面客户端转成标准 API 的本地网关、以及零依赖的编排内核。

| 项目 | 定位 | 技术 | 入口 |
| :--- | :--- | :--- | :--- |
| **Antigravity Agent Protocol** | 生产级多智能体工程规范：上下文纯净、防漂移、红队审计与 TDD 验证 | Spec | [antigravity-agent-protocol](https://github.com/AlphaFDE/antigravity-agent-protocol) |
| **2API Local Gateway Suite** | 桌面端与多账号池转标准 OpenAI / Responses API 的本地网关矩阵 | Python / JS | [agy2api](https://github.com/AlphaFDE/agy2api) · [raccoon2api](https://github.com/AlphaFDE/raccoon2api) · [dumate2api](https://github.com/AlphaFDE/dumate2api) · [qwenwork2api](https://github.com/AlphaFDE/qwenwork2api) |
| **GenAI Open Agent** | 零依赖、纯标准库的波次 DAG 多智能体编排内核 | Python | [genai-open-agent](https://github.com/AlphaFDE/genai-open-agent) |
| **AutoGLM Agent** | 端侧自愈智能体：多通道定位 + Watchdog + 轨迹存证 | Python | [zhipu-autoglm-agent](https://github.com/AlphaFDE/zhipu-autoglm-agent) |

### 三 · Enterprise Suites & FDE —— 企业行业套件与现场工程交付

面向企业客户：驻场交付的定制智能体与业务系统，以及可复用的行业套件。

| 项目 | 定位 | 形态 | 入口 |
| :--- | :--- | :--- | :--- |
| **AlphaFDE 驻场工程交付** | 工程师驻场定制智能体与业务系统，源码交付 + 私有化部署 | 服务 | [alphafde.cn](https://alphafde.cn) |
| **alpha-gtm** | 湖州冠英出海 GTM Harness：内容生产与线索闭环，一人运营 30 国账号 | 后端套件 / Go | [alpha-gtm](https://github.com/AlphaFDE/alpha-gtm) |
| **coze-skills-agent** | 电商提效插件：广告法合规审查 / 差评归因 / 英文回复 | 插件套件 | [coze-skills-agent](https://github.com/AlphaFDE/coze-skills-agent) |
| **AlphaFDE-Studio** | 园区政策雷达：政策智能匹配与企业服务 | Web | [AlphaFDE-Studio](https://github.com/AlphaFDE/AlphaFDE-Studio) |
| **SUKS InspectAI** | 工业表面缺陷纯 CPU 亚秒级三通道质检引擎 | 质检引擎 | [suks-suzhou-inspectai](https://github.com/AlphaFDE/suks-suzhou-inspectai) |

完整的定位、技术栈、状态与入口见 [PRODUCTS.md](PRODUCTS.md)。

<a id="open-source"></a>

## 开源

底层能力全部开源，可单独取用，也可作为企业交付的底座。

- 智能体工程协议：[antigravity-agent-protocol](https://github.com/AlphaFDE/antigravity-agent-protocol)
- 本地 2API 网关：[agy2api](https://github.com/AlphaFDE/agy2api) · [raccoon2api](https://github.com/AlphaFDE/raccoon2api) · [dumate2api](https://github.com/AlphaFDE/dumate2api) · [qwenwork2api](https://github.com/AlphaFDE/qwenwork2api)
- 编排内核与端侧智能体：[genai-open-agent](https://github.com/AlphaFDE/genai-open-agent) · [zhipu-autoglm-agent](https://github.com/AlphaFDE/zhipu-autoglm-agent)

<a id="articles"></a>

## 文章

来自一线的驻场记录与工程方法论，长期更新：

1. [为什么买了 10 个 AI SaaS 账号，电商团队最后还是手动复制粘贴？](articles/01_why_ecommerce_ai_saas_fails_and_fde_wins.md)
2. [企业私有大模型网关怎么搭？——为什么不要让员工直接绑个人信用卡刷 API](articles/02_private_model_gateway_field_guide.md)
3. [为什么 95% 的企业 AI 改造死在 PoC？FDE 如何带队趟雷](articles/03_why_95_percent_enterprise_ai_dies_in_poc_fde_playbook.md)
4. [拆解真正能跑的「AI 原生公司」（ANC）架构](articles/04_decoding_real_ai_native_company_anc_architecture.md)
5. [从硅谷特种部队到中国产业带泥地：FDE 如何在中国企业真正把 AI 跑通](articles/05_fde_in_china_industrial_grounding.md)
6. [拆解中国企业大模型落地的「最后一公里」：非标 DAG 与本地私有网关](articles/06_penetrating_legacy_enterprise_systems_with_fde_dag.md)

<a id="contact"></a>

## 联系

- 官网与项目咨询：[alphafde.cn](https://alphafde.cn)
- 业务全景与交付标准：[AlphaFDE/alphaFDE-CN](https://github.com/AlphaFDE/alphaFDE-CN)
- GitHub：[github.com/AlphaFDE](https://github.com/AlphaFDE)

## License

本仓库内容与代码采用 [Apache License 2.0](LICENSE)。