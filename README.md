# 人工智能课程学习笔记

> 版本：3.0
>
> 整理日期：2026-12-15
>
> 内容范围：人工智能基础、DeepSeek API、GitHub 网页协作、Skills 与 Agent、土壤与树体养分分析 Skill 实战

这是一套“概念理解 + 动手实践 + 可复现研究 + 复习自测”四合一的学习笔记。内容按照真实学习顺序组织：先理解人工智能，再通过 API 让模型进入程序，用 [GitHub](https://github.com/) 保存与协作，通过 [Agent Skills](https://agentskills.io) 复用专业流程，最后把养分组成数据分析封装成可验证的研究 Skill。

> **在线阅读：** [打开完整单页网页版](https://guoyy-2026.github.io/ai-course-notes/)

## 学习地图

```text
人工智能基础
     ↓  理解概念与流程
DeepSeek API
     ↓  让模型可被程序调用
GitHub
     ↓  保存、展示与协作
Skills 与 Agent
     ↓  封装专业流程并扩展能力
养分分析 Skill 实战
     ↓  用组成统计处理真实科研问题
持续实践与复习
```

| 课程 | 授课日期 | 模块 | 核心问题 | 学完后应能完成 |
| --- | --- | --- | --- | --- |
| 第 1 课 | 2026-11-16 | 01 人工智能基础 | 机器怎样从数据中得到判断能力？ | 用“数据—模型—训练—评估—推理”解释一个 AI 应用 |
| 第 2 课（上） | 2026-11-30 | 02 DeepSeek API | 程序或兼容工具怎样安全地调用大模型？ | 使用环境变量和 API Key 发出一次对话请求 |
| 第 2 课（下） | 2026-11-30 | 03 GitHub 网页协作 | 文件怎样保存、追踪和多人协作？ | 创建仓库、上传文件、提交修改和发起 Pull Request |
| 第 3 课 | 2026-12-07 | 04 Skills 与 Agent | Agent 怎样发现、加载并调用专业 Skill？ | 识别 Skill、Tool、MCP 的边界，并选择合适 Skill |
| 第 4 课 | 2026-12-14 | 05 土壤与树体养分分析 Skill 实战 | 怎样把专业分析方法封装成可复用、可验证的 Skill？ | 解释 `rclr`、稳健 Aitchison、PERMANOVA、`envfit` 和变异分解的适用边界 |
| 复习 | — | 06 复习速查 | 怎样快速找回重点？ | 完成课程自测，定位薄弱知识点 |

## 文件导航

- [01 人工智能基础](01-人工智能基础.md)
- [02 DeepSeek API](02-DeepSeek-API.md)
- [03 GitHub 网页协作](03-GitHub-网页协作.md)
- [04 Skills 与 Agent](04-Skills与Agent.md)
- [05 土壤与树体养分分析 Skill 实战](05-土壤与树体养分分析Skill实战.md)
- [06 复习速查](06-复习速查.md)
- [学习进度清单](学习进度清单.md)
- [在线单页完整版](https://guoyy-2026.github.io/ai-course-notes/)
- [网页源文件](index.html)
- [PDF 打印版](人工智能课程笔记.pdf)

配套实践文件：

- `examples/deepseek_chat.py`：使用 OpenAI Python SDK 调用 DeepSeek API 的最小示例。
- `examples/requirements.txt`：示例所需的 Python 依赖。
- `.env.example`：环境变量格式示例，不含真实密钥。
- `.gitignore`：防止 `.env`、缓存等敏感或临时文件进入仓库。

## 网页版说明

[index.html](index.html) 是单页阅读入口，会按课程顺序加载全部 Markdown 笔记，并在同一页面中提供目录、公式、代码块、表格、打印和移动端阅读。

Markdown 内容更新后，可在项目根目录运行：

```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\build-site.ps1
```

网页由 GitHub Pages 直接发布，不需要另外部署服务器。

## 课程安排

### 11 月 16 日：建立全局认识

1. 阅读“人工智能基础”。
2. 用自己的话画出：数据 → 特征 → 模型 → 预测 → 评估。
3. 区分 AI、机器学习、深度学习、生成式 AI 和 LLM。
4. 完成章末自测题。

### 11 月 30 日：连接模型并建立协作仓库

1. 在 [DeepSeek 开放平台](https://platform.deepseek.com/)创建 API Key。
2. 把 Key 放进本地 `.env`，不要粘贴到公开聊天、截图或代码中。
3. 在兼容客户端中配置 DeepSeek，或安装依赖并运行示例，得到一次模型回答。
4. 修改提示词，观察输出变化。
5. 在 [GitHub](https://github.com/) 创建仓库、上传笔记并完成一次 Commit。
6. 完成一次错误排查记录，并检查仓库中没有真实密钥。

### 12 月 7 日：用 Skills 扩展 Agent

1. 理解 Skill、Prompt、Tool、MCP 和 Agent 的区别。
2. 查看常用 Skill 的名称、描述和官方入口。
3. 根据交付物选择 Skill，例如 PDF、文档、网页测试或 Skill 创建。
4. 创建一个最小自定义 Skill，并检查其触发描述与权限边界。
5. 用 Issue 记录待改进项，通过分支和 Pull Request 提交修改。

### 12 月 14 日：Skill 实战——养分组成数据分析

1. 了解 `soil-tree-nutrient-analysis` Skill 的输入、分析步骤和结论边界。
2. 区分养分组成变量与 pH、海拔、管理等外生协变量。
3. 理解含零组成数据为什么使用 `rclr` 与稳健 Aitchison 距离。
4. 掌握 PCA/RDA、PERMANOVA、`betadisper`、`envfit` 和 `varpart` 的作用。
5. 能区分“演示数据验证了软件流程”和“得到真实芒果营养诊断结论”。
6. 按照随机种子、包版本和复现报告记录分析证据。

## 首先纠正一个常见说法

“使用 [DeepSeek](https://platform.deepseek.com/) API Key 登录 [ChatGPT](https://chatgpt.com/)”在严格意义上并不成立。ChatGPT 是面向用户的聊天产品，DeepSeek API Key 是调用 DeepSeek 模型的开发者凭证，两者不是同一个账号系统。

正确理解是：

- DeepSeek API 可以使用与 [OpenAI API](https://platform.openai.com/docs/api-reference) 兼容的调用格式。
- 在一些支持“自定义 API 地址”的客户端或程序里，可以填写 DeepSeek 的 `base_url` 和 API Key 来调用 DeepSeek 模型。
- API Key 不会把用户登录到 ChatGPT 网页，也不等同于 ChatGPT 账户。

## 安全底线

- 永远不要把真实 API Key 写进 README、截图、公开仓库或聊天消息。
- 密钥泄露后应立即在平台撤销并重新生成。
- 使用单独的密钥、设置额度，并定期检查用量。
- 提交前查看 `git diff`，确认没有把 `.env` 或密钥带入版本历史。

## 官方参考

- [DeepSeek API：首次调用 API](https://api-docs.deepseek.com/zh-cn/)
- [GitHub 文档：GitHub 帐户入门](https://docs.github.com/zh/get-started/onboarding/getting-started-with-your-github-account)
- [GitHub 文档：创建仓库](https://docs.github.com/zh/repositories/creating-and-managing-repositories/creating-a-new-repository)
- [OpenAI Codex Skills 文档](https://developers.openai.com/codex/skills)
- [Agent Skills 开放标准](https://agentskills.io)
- [OpenAI Skills Catalog](https://github.com/openai/skills)
- [Anthropic Agent Skills 示例仓库](https://github.com/anthropics/skills)
- [digitalskill：土壤与树体养分数据分析](https://github.com/Guoyy-2026/digitalskill)
- [vegan 官方文档](https://vegandevs.github.io/vegan/)
- [vegan 官方源码](https://github.com/vegandevs/vegan)

> 产品界面、模型名称和价格可能变化。实践前应再次查看官方文档；本笔记把容易变化的细节单独标出，避免死记。
