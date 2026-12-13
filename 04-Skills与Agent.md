# 第 3 课：Skills 引入与常用 Skill 整理

> **授课日期：** 2026 年 12 月 7 日
>
> **课程定位：** 理解 Agent Skills 的组织方式，掌握 Agent 发现、加载和调用 Skill 的基本原理，并按用途整理常用 Skill。

## 课程目标

1. 理解 Skill 是什么，以及它与提示词、工具、MCP、Agent 的区别。
2. 说清 Agent 从任务识别到加载 `SKILL.md`、调用工具和验证结果的基本流程。
3. 按类别查阅常用 Skill，并能根据任务选择合适的 Skill。
4. 建立第三方 Skill 的安全意识：先审查，再授予权限。

## 1. Skill 是什么

[Agent Skills](https://agentskills.io) 是一种把“完成任务的方法”封装成可复用目录的开放标准。一个 Skill 通常包含：

```text
skill-name/
├── SKILL.md          # 必需：元数据与执行说明
├── references/       # 可选：需要时再读取的参考资料
├── scripts/          # 可选：可执行的辅助脚本
└── assets/           # 可选：模板、图片或其他资源
```

Skill 的核心不是一段“万能回答”，而是让 Agent 在特定任务中遵循稳定流程，并在需要时使用配套脚本和资料。

可以把它理解为：

> **Skill = 任务说明 + 专业流程 + 可选脚本与资源。**

写一次，能够在支持 Agent Skills 的不同 Agent 产品中复用。不同产品的安装方式、权限和界面可能不同，但核心文件结构相近。

## 2. Agent 为什么能调用 Skill

典型调用过程如下：

```text
用户提出任务
    ↓
Agent 查看可用 Skill 的名称与描述
    ↓
判断哪个 Skill 与任务匹配
    ↓
加载对应 SKILL.md，获取详细步骤
    ↓
按需读取 references/、运行 scripts/、调用工具
    ↓
检查输出是否满足任务要求
    ↓
向用户交付结果
```

通常会采用“渐进式加载”：

| 层级 | Agent 先看到什么 | 目的 |
| --- | --- | --- |
| 1. 发现 | Skill 名称与简短描述 | 快速判断是否相关 |
| 2. 加载 | `SKILL.md` 的完整说明 | 获得任务流程、约束和检查标准 |
| 3. 深入 | 引用文件、脚本和资源 | 只在确实需要时读取，减少上下文浪费 |

这说明 Skill 不是一次性把所有资料塞进上下文。描述写得是否清楚，会直接影响 Agent 能否在正确时机选择它。

### 2.1 自动匹配与显式调用

- **自动匹配：** 用户描述任务，Agent 根据 Skill 描述自行判断是否使用。
- **显式调用：** 用户在请求中点名 Skill，例如“使用 `pdf` Skill 读取这份 PDF 并提取表格”。

显式点名通常更稳定，适合复杂任务或已经知道应使用哪个专业流程的场景。无论哪种方式，Agent 仍需遵守当前会话的权限边界。

### 2.2 Skill 不会自动获得新权限

Skill 是“告诉 Agent 怎样做”，不是“自动允许 Agent 访问任何系统”。读取文件、运行脚本、联网、修改仓库等操作仍受 Agent 平台、工具配置和用户授权限制。

## 3. Skill、Prompt、Tool、MCP 与 Agent

| 概念 | 解决的问题 | 例子 |
| --- | --- | --- |
| Prompt | 这次任务要做什么、按什么约束回答 | “把本文整理成三列表格” |
| Tool | Agent 能执行什么动作 | 读写文件、搜索网页、运行命令 |
| MCP | 怎样以统一协议向 Agent 暴露外部工具和数据 | 连接数据库、项目管理平台或本地服务 |
| Skill | 某类任务应采用什么专业流程 | 用固定规范创建 PDF、PPT 或测试网页 |
| Agent | 模型在上下文中规划、调用工具并根据结果继续行动 | 读取需求 → 修改文件 → 测试 → 汇报 |

一个便于记忆的关系是：

```text
Agent 做决策
  ├── 使用 Tool / MCP 执行动作
  ├── 按 Skill 掌握专业流程
  └── 根据 Prompt 理解本次目标
```

Skill 和 MCP 可以组合使用。例如，一个 Skill 可以规定“先用浏览器检查页面、再读取控制台日志、最后截图验证”，而 MCP 或内置工具提供实际访问浏览器和文件系统的能力。

## 4. 一个最小 Skill 的结构

```markdown
---
name: course-note-review
description: 检查课程 Markdown 的日期、标题层级、链接和术语一致性。用户要求审查或整理课程笔记时使用。
---

# Course Note Review

## 工作步骤

1. 读取目标 Markdown 文件。
2. 检查每一课的授课日期。
3. 检查标题编号是否连续。
4. 验证链接和本地文件路径。
5. 汇总问题，不擅自删除有效内容。
```

`name` 与 `description` 是发现 Skill 的关键元数据。描述应同时回答：

- Skill 能做什么？
- 什么时候应该使用？
- 哪些情况不应使用？

目录名一般使用小写英文和连字符，例如 `course-note-review`。

## 5. 常用 Skill 分类清单

> 下列名称来自公开示例与 Codex 系统 Skill。公开目录和可用范围会变化，点击名称可查看对应说明；实际使用前应以当前产品的 Skill 列表和官方文档为准。

### 5.1 文档与办公

| Skill | 用途说明 |
| --- | --- |
| [PDF](https://github.com/anthropics/skills/tree/main/skills/pdf) | 读取、提取、拆分、合并 PDF，处理表单、图片和 OCR。 |
| [DOCX](https://github.com/anthropics/skills/tree/main/skills/docx) | 创建、读取和编辑 Word 文档，处理目录、页眉页脚、批注等格式。 |
| [PPTX](https://github.com/anthropics/skills/tree/main/skills/pptx) | 创建、修改和解析 PowerPoint 演示文稿，适合模板化汇报。 |
| [XLSX](https://github.com/anthropics/skills/tree/main/skills/xlsx) | 创建、读取和编辑电子表格，处理公式、图表、清洗和格式。 |
| [Jupyter Notebook](https://github.com/openai/skills/tree/main/skills/.curated/jupyter-notebook) | 创建和修改 Jupyter Notebook，组织可复现的数据分析过程。 |

### 5.2 开发、测试与仓库协作

| Skill | 用途说明 |
| --- | --- |
| [Skill Creator](https://github.com/openai/skills/tree/main/skills/.system/skill-creator) | 创建新 Skill、优化描述、设计测试用例并评估触发准确性。 |
| [MCP Builder](https://github.com/anthropics/skills/tree/main/skills/mcp-builder) | 设计和实现 MCP Server，把外部 API 或服务封装为 Agent 可调用的工具。 |
| [WebApp Testing](https://github.com/anthropics/skills/tree/main/skills/webapp-testing) | 使用 Playwright 测试本地网页，检查交互、截图和控制台错误。 |
| [Playwright](https://github.com/openai/skills/tree/main/skills/.curated/playwright) | 执行浏览器自动化，复现页面流程并收集运行证据。 |
| [GH Fix CI](https://github.com/openai/skills/tree/main/skills/.curated/gh-fix-ci) | 排查 GitHub Actions 持续集成失败，定位错误并修复流水线。 |
| [GH Address Comments](https://github.com/openai/skills/tree/main/skills/.curated/gh-address-comments) | 处理 GitHub Pull Request 的审查意见，逐条修改并回复。 |

### 5.3 视觉、网页与内容创作

| Skill | 用途说明 |
| --- | --- |
| [Image Generation](https://github.com/openai/skills/tree/main/skills/.system/imagegen) | 生成或编辑位图，例如插图、纹理、产品视觉和透明背景素材。 |
| [Canvas Design](https://github.com/anthropics/skills/tree/main/skills/canvas-design) | 通过设计方法和程序化画布制作海报、视觉设计与静态艺术。 |
| [Frontend Design](https://github.com/anthropics/skills/tree/main/skills/frontend-design) | 为网页或界面建立明确的视觉方向、字体、配色和布局。 |
| [Web Artifacts Builder](https://github.com/anthropics/skills/tree/main/skills/web-artifacts-builder) | 使用现代前端技术构建包含状态、路由或复杂组件的网页制品。 |

### 5.4 Agent 使用与扩展

| Skill | 用途说明 |
| --- | --- |
| [OpenAI Docs](https://github.com/openai/skills/tree/main/skills/.system/openai-docs) | 查询并核对 Codex、ChatGPT 和 OpenAI API 的官方行为与配置。 |
| [Skill Installer](https://github.com/openai/skills/tree/main/skills/.system/skill-installer) | 从精选目录或 GitHub 仓库安装 Skill，并在安装后检查可用性。 |
| [Plugin Creator](https://github.com/openai/skills/tree/main/skills/.system/plugin-creator) | 把 Skill、MCP、命令等能力组织成可分发和复用的插件。 |

## 6. 怎样选择一个 Skill

选择顺序可以概括为：

1. **先识别交付物。** 是 PDF、Word、幻灯片、表格、网页，还是一个代码修复任务？
2. **再识别主要动作。** 是读取、创建、编辑、测试、审查，还是安装？
3. **检查边界。** Skill 的描述是否真的覆盖当前任务，是否需要另一个 Skill 配合？
4. **确认权限。** 任务是否允许联网、执行脚本、修改文件或发布内容？
5. **保留验证步骤。** 例如网页要测试、文档要渲染检查、链接要实际验证。

只有名称相似并不意味着适用。比如“制作一个 PDF”可能需要文档 Skill；“解释 PDF 格式原理”则不一定需要加载完整的文档处理流程。

## 7. 安装与使用须知

不同产品的 Skill 安装方式不同。在 Codex 中，系统 Skill 可能在升级后自动提供；其他 Skill 可通过技能安装器、插件市场或项目中的 `.agents/skills` 目录管理。

官方资料同时显示，公开的 [OpenAI Skills Catalog](https://github.com/openai/skills) 已将更完整的示例入口指向 [OpenAI Plugins](https://github.com/openai/plugins)。这属于产品目录的演进，不改变 Skill 的基本结构，但安装命令和推荐入口应以当前 [Codex Skills 文档](https://developers.openai.com/codex/skills) 为准。

使用第三方 Skill 前至少检查：

- `SKILL.md` 是否说明了触发条件、执行步骤和输出标准。
- 脚本是否会读取、修改或上传敏感数据。
- 是否要求不必要的网络、Shell、Git 或云服务权限。
- 引用的外部链接、依赖包和许可证是否可信。
- 是否能用测试样例验证结果，而不仅是相信说明文字。

## 8. Skill 的安全底线

- 不把 API Key、密码和隐私材料写进 Skill 示例。
- 不直接运行来源不明的脚本。
- 先阅读代码，再授予文件系统、网络或发布权限。
- 对自动触发保持警惕：描述过宽可能导致 Agent 在不合适的任务中加载 Skill。
- 对外部写入、删除、付款或正式发布保留人工确认。
- 记录 Skill 来源、版本和用途，方便审计与撤销。

## 9. 本章练习

### 练习 A：判断调用关系

为下列任务选择主要 Skill，并说明可能配合哪些工具：

1. 把课程 Markdown 导出为 PDF 并检查分页。
2. 为学习笔记网页增加一个 Skills 导航区，并测试移动端。
3. 创建一个“课程日期检查”Skill，用于检查每课是否有授课日期。
4. 从 GitHub PR 中读取审查意见并逐条修改。

### 练习 B：写一个 Skill 描述

为一门“论文阅读”Skill 编写 `name` 和 `description`，说明它何时应触发、应完成什么、什么时候不应使用。

### 练习 C：安全检查

假设一个第三方 Skill 要求自动读取整个用户目录并上传分析结果。请列出使用前必须确认的问题，并判断在缺少明确授权时是否应拒绝执行。

## 10. 本章自测

1. Skill 与普通提示词有什么区别？
2. Agent 如何判断应该加载哪个 Skill？
3. 为什么 Skill 通常采用渐进式加载？
4. Skill 与 Tool、MCP 分别负责什么？
5. 为什么安装第三方 Skill 前需要检查脚本和权限？
6. 描述 `SKILL.md` 中最关键的两个元数据字段。

### 参考答案要点

1. 提示词描述一次任务；Skill 封装可复用的专业流程、资源和脚本。
2. 根据用户任务与 Skill 名称、描述的匹配程度，也可由用户显式点名。
3. 先看简短元数据，匹配后再加载完整说明和资源，可减少上下文占用。
4. Skill 提供方法与流程；Tool 提供动作；MCP 提供连接外部能力的标准协议。
5. 脚本可能访问文件或网络，错误或恶意流程可能造成数据泄露、误修改或越权操作。
6. `name` 用于标识，`description` 说明用途和触发条件。

## 11. 官方参考

- [Agent Skills 开放标准](https://agentskills.io)
- [OpenAI Codex Skills](https://developers.openai.com/codex/skills)
- [OpenAI Plugins 构建指南](https://developers.openai.com/codex/plugins/build)
- [OpenAI Skills Catalog](https://github.com/openai/skills)
- [OpenAI Plugins 示例仓库](https://github.com/openai/plugins)
- [Anthropic Agent Skills 示例仓库](https://github.com/anthropics/skills)
- [Anthropic：什么是 Skills](https://support.claude.com/en/articles/12512176-what-are-skills)
- [Anthropic：用 Agent Skills 装备 Agent](https://anthropic.com/engineering/equipping-agents-for-the-real-world-with-agent-skills)
