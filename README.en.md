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
  <a href="README.md">简体中文</a> · English
</p>

<p align="center">
  <a href="https://alphafde.cn"><img src="https://img.shields.io/static/v1?label=website&message=alphafde.cn&labelColor=333333&color=666666" alt="alphafde.cn" /></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-Apache--2.0-666666?labelColor=333333" alt="Apache 2.0 license" /></a>
  <a href="https://github.com/AlphaFDE/antigravity-agent-protocol/stargazers"><img src="https://img.shields.io/github/stars/AlphaFDE/antigravity-agent-protocol?label=antigravity&labelColor=333333&color=666666&logo=github" alt="antigravity-agent-protocol stars" /></a>
  <a href="https://github.com/AlphaFDE/dumate2api/stargazers"><img src="https://img.shields.io/github/stars/AlphaFDE/dumate2api?label=dumate2api&labelColor=333333&color=666666&logo=github" alt="dumate2api stars" /></a>
  <a href="https://github.com/AlphaFDE/mcvibe/stargazers"><img src="https://img.shields.io/github/stars/AlphaFDE/mcvibe?label=mcvibe&labelColor=333333&color=666666&logo=github" alt="mcvibe stars" /></a>
</p>

---

AlphaFDE is a forward-deployed engineering team based in Hangzhou. Our engineers sit inside e-commerce, consumer, cross-border and manufacturing companies, ship agents into real workflows, and hand over the full source and container images. Data and model spend stay on the customer's own servers.

Three layers of product: consumer and creator apps, reusable open agent protocols and local gateways, and enterprise suites delivered on site. Everything below maps to a real repository or a live product.

<a id="products"></a>

## Product matrix

### 1 · Consumer & Creator Apps

Desktop, mini-program and interactive web products for individual users. Open repositories link directly; private products list only form and status.

| Product | What it is | Form | Entry |
| :--- | :--- | :--- | :--- |
| **Alpha Studio** | AI visual generation and persona workspace: concurrent generation, template asset library, memory engine | Desktop / private | — |
| **Alpha Nexus** | Local-first AI social multi-account and publishing workspace (Go + Electron) | Desktop / private | — |
| **Watcha MiniApp** | Watcha AI one-page reading and schedule triage; 130KB main bundle, offline fallback | WeChat mini-program | [watcha-wechat-miniapp](https://github.com/AlphaFDE/watcha-wechat-miniapp) |
| **McVibe** | Personal life-log and analytics dashboard built on MCP | Web | [mcvibe](https://github.com/AlphaFDE/mcvibe) |
| **Immersive Drama Agent** | Interactive narrative agent with anti-drift state machine and emotion TTS | Python | [minimax-abab-drama](https://github.com/AlphaFDE/minimax-abab-drama) |
| **Cyber FengShui / Web Labs** | Lightweight consumer web experiences and experiments | Web | [code-feng-shui](https://github.com/AlphaFDE/code-feng-shui) · [midnight-duty](https://github.com/AlphaFDE/midnight-duty) |

### 2 · Open Runtime & Gateways

Reusable infrastructure: agent engineering protocols, local gateways that turn desktop clients into standard APIs, and a zero-dependency orchestration kernel.

| Project | What it is | Tech | Entry |
| :--- | :--- | :--- | :--- |
| **Antigravity Agent Protocol** | Production agentic spec: context purity, anti-drift, red-team audit, TDD verification | Spec | [antigravity-agent-protocol](https://github.com/AlphaFDE/antigravity-agent-protocol) |
| **2API Local Gateway Suite** | Local gateways turning desktop clients and account pools into OpenAI / Responses API | Python / JS | [agy2api](https://github.com/AlphaFDE/agy2api) · [raccoon2api](https://github.com/AlphaFDE/raccoon2api) · [dumate2api](https://github.com/AlphaFDE/dumate2api) · [qwenwork2api](https://github.com/AlphaFDE/qwenwork2api) |
| **GenAI Open Agent** | Zero-dependency, stdlib-only wave-DAG multi-agent orchestration kernel | Python | [genai-open-agent](https://github.com/AlphaFDE/genai-open-agent) |
| **AutoGLM Agent** | On-device self-healing agent: multi-channel grounding, watchdog, trace recording | Python | [zhipu-autoglm-agent](https://github.com/AlphaFDE/zhipu-autoglm-agent) |

### 3 · Enterprise Suites & FDE

On-site delivery for enterprise clients, plus reusable industry suites.

| Project | What it is | Form | Entry |
| :--- | :--- | :--- | :--- |
| **AlphaFDE on-site delivery** | Engineers build custom agents and business systems on site; full source, private deployment | Service | [alphafde.cn](https://alphafde.cn) |
| **alpha-gtm** | Guanying export GTM harness: content production and lead loop; one person, 30 markets | Backend / Go | [alpha-gtm](https://github.com/AlphaFDE/alpha-gtm) |
| **coze-skills-agent** | E-commerce plugin suite: ad-law compliance, negative-review attribution, English replies | Plugin suite | [coze-skills-agent](https://github.com/AlphaFDE/coze-skills-agent) |
| **AlphaFDE-Studio** | Park policy radar: policy matching and enterprise services | Web | [AlphaFDE-Studio](https://github.com/AlphaFDE/AlphaFDE-Studio) |
| **SUKS InspectAI** | Industrial surface-defect inspection engine, CPU-only, sub-second, three channels | Inspection engine | [suks-suzhou-inspectai](https://github.com/AlphaFDE/suks-suzhou-inspectai) |

Full positioning, stack, status and entry points: [PRODUCTS.md](PRODUCTS.md).

<a id="open-source"></a>

## Open source

The infrastructure is open and usable on its own, or as the base for enterprise delivery.

- Agent protocol: [antigravity-agent-protocol](https://github.com/AlphaFDE/antigravity-agent-protocol)
- Local 2API gateways: [agy2api](https://github.com/AlphaFDE/agy2api) · [raccoon2api](https://github.com/AlphaFDE/raccoon2api) · [dumate2api](https://github.com/AlphaFDE/dumate2api) · [qwenwork2api](https://github.com/AlphaFDE/qwenwork2api)
- Orchestration and on-device agents: [genai-open-agent](https://github.com/AlphaFDE/genai-open-agent) · [zhipu-autoglm-agent](https://github.com/AlphaFDE/zhipu-autoglm-agent)

<a id="articles"></a>

## Articles

Field notes and engineering methodology from on-site delivery (in Chinese):

1. [Why buying 10 AI SaaS accounts still ends in manual copy-paste](articles/01_why_ecommerce_ai_saas_fails_and_fde_wins.md)
2. [How to build a private LLM gateway](articles/02_private_model_gateway_field_guide.md)
3. [Why 95% of enterprise AI projects die in PoC](articles/03_why_95_percent_enterprise_ai_dies_in_poc_fde_playbook.md)
4. [Decoding the AI-native company (ANC) architecture](articles/04_decoding_real_ai_native_company_anc_architecture.md)
5. [From Silicon Valley to China's industrial belts: making AI work on site](articles/05_fde_in_china_industrial_grounding.md)
6. [The last mile of enterprise LLM adoption: non-standard DAG and private gateways](articles/06_penetrating_legacy_enterprise_systems_with_fde_dag.md)

<a id="contact"></a>

## Contact

- Website and project inquiries: [alphafde.cn](https://alphafde.cn)
- Business overview and delivery standards: [AlphaFDE/alphaFDE-CN](https://github.com/AlphaFDE/alphaFDE-CN)
- GitHub: [github.com/AlphaFDE](https://github.com/AlphaFDE)

## License

Content and code in this repository are licensed under the [Apache License 2.0](LICENSE).