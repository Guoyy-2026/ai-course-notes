# 第 2 课（下）：GitHub 网站与网页协作

> **授课日期：** 2026 年 11 月 30 日
>
> **课程定位：** 理解 Git 与 GitHub 的关系，能够从网页创建仓库、上传文件、提交修改，并用 Issue、分支和 Pull Request 记录协作过程。

## 课程目标

1. 分清 [Git](https://git-scm.com/) 与 [GitHub](https://github.com/)。
2. 用网页创建仓库、编辑文件、提交版本。
3. 理解 Issue、Fork、Branch、Pull Request 的用途。
4. 安全地把 AI 学习笔记保存到 GitHub。

## 1. 本课工具与网站

| 名称 | 用途 | 官方入口 |
| --- | --- | --- |
| GitHub | 托管仓库、展示项目和协作 | [打开 GitHub](https://github.com/) |
| GitHub 注册页 | 创建 GitHub 账户 | [注册账户](https://github.com/signup) |
| GitHub Docs | 查询仓库、Issue、PR 和账户安全说明 | [阅读文档](https://docs.github.com/zh) |
| Git | 本地版本控制工具 | [下载 Git](https://git-scm.com/downloads) |
| GitHub Desktop | 使用图形界面管理本地仓库 | [下载 GitHub Desktop](https://desktop.github.com/) |
| GitHub CLI | 在终端中操作仓库、Issue 和 PR | [安装 GitHub CLI](https://cli.github.com/) |
| Markdown Guide | 查询 Markdown 基础语法 | [阅读指南](https://www.markdownguide.org/) |

## 2. Git 与 GitHub 的区别

| 名称 | 是什么 | 解决什么问题 |
| --- | --- | --- |
| [Git](https://git-scm.com/) | 版本控制工具 | 记录文件每次修改，可查看历史、比较和回退 |
| [GitHub](https://github.com/) | 托管 Git 仓库的网站与协作平台 | 云端保存、展示项目、多人讨论和审查 |

可以理解为：

- Git 是“时间机器 + 版本账本”。
- GitHub 是“云端项目主页 + 协作工作台”。
- 只用 GitHub 网页也可以完成不少操作，但深入学习时仍需要理解 Git 的提交概念。

## 3. 核心概念对照

| 英文 | 中文 | 直观理解 |
| --- | --- | --- |
| Repository / Repo | 仓库 | 一个项目文件夹及其全部版本历史 |
| Commit | 提交 | 一次有说明的文件修改快照 |
| Branch | 分支 | 从某条主线分出的独立工作区 |
| Main | 主分支 | 通常保存相对稳定的版本 |
| Pull Request / PR | 拉取请求 | 请求把一个分支的修改合并到另一个分支 |
| Issue | 议题 | 记录任务、问题、建议或讨论 |
| Fork | 复刻 | 在别人的项目基础上创建属于自己的副本 |
| Clone | 克隆 | 把远程仓库完整下载到本地 |
| Merge | 合并 | 把一个分支的修改并入目标分支 |
| README | 仓库说明 | 首页展示项目用途、使用方法和目录 |

## 4. 账户安全

1. 使用唯一强密码。
2. 验证邮箱。
3. 开启双重身份验证（2FA）。
4. 不把密码、API Key、身份信息放入仓库。
5. 公开仓库默认全世界可见，创建前先考虑内容是否适合公开。

## 5. 从零创建第一个仓库

### 网页操作路径

1. 登录 [GitHub](https://github.com/login)。
2. 点击右上角 `+`，选择 `New repository`。
3. 填写仓库名，例如 `ai-course-notes`。
4. 选择可见性：`Public` 或 `Private`。
5. 勾选 `Add a README file`。
6. 选择许可证（个人学习笔记可先不选；公开分享他人代码或素材时需留意许可要求）。
7. 点击 `Create repository`。

### README 建议结构

```markdown
# AI 课程笔记

## 项目简介
记录人工智能基础、DeepSeek API 与 GitHub 协作的学习过程。

## 目录
- 人工智能基础
- DeepSeek API
- GitHub 网页协作

## 学习目标
- 理解 AI 基本流程
- 完成一次安全的 API 调用
- 用版本管理记录修改

## 注意
本仓库不包含任何真实 API Key。
```

## 6. 网页编辑、上传与提交

在仓库中打开文件后点击铅笔图标，即可编辑。

提交时，GitHub 通常要求填写说明并选择提交位置。保持“一次提交只处理一个明确问题”的习惯。

### 上传已有文件

如果文件已经保存在电脑上，可以不走本地 Git，直接在网页完成第一次上传：

1. 打开目标仓库。
2. 点击 `Add file`，选择 `Upload files`。
3. 将 Markdown、图片或示例文件拖入页面。
4. 在提交说明中写清上传内容，例如“新增第 3 课 Skills 课程笔记”。
5. 选择直接提交到 `main`，或创建新分支并发起 Pull Request。
6. 点击 `Commit changes`。

上传前检查文件名、编码、图片路径与密钥。网页可以上传文件，但大规模修改和本地测试仍更适合使用 Git 或 GitHub Desktop。

### 好的提交说明

```text
补充 DeepSeek API 的 401 错误排查步骤
修正 README 中的课程目录链接
新增人工智能基础第三章自测题
```

### 不好的提交说明

```text
update
改了一下
123
最终最终版真的最终
```

好的说明应该让未来的自己只看一行就知道改了什么。

## 7. 查看历史和比较差异

提交后可以点击 `History` 或相关历史入口查看：

- 谁修改了文件。
- 什么时间提交。
- 提交说明是什么。
- 具体增加、删除或修改了哪些行。

GitHub 展示的差异中：

- 绿色通常表示增加。
- 红色通常表示删除。

版本历史的价值在于：

- 找到错误是从哪次修改开始的。
- 比较两个想法。
- 必要时恢复过去的版本。
- 证明学习过程是逐步积累的。

## 8. 分支与 Pull Request

分支让你在不影响主分支的情况下修改内容。

```text
main
 ├── 保持稳定内容
 └── add-api-notes
       ├── 编写新章节
       ├── 修改错误
       └── 检查完成后发起 PR
```

### 网页操作流程

1. 在仓库中创建分支，例如 `add-api-notes`。
2. 在新分支中编辑文件。
3. 提交修改。
4. 点击 `Compare & pull request`。
5. 填写标题和修改说明。
6. 检查 `Files changed` 中的差异。
7. 确认无误后点击 `Create pull request`。
8. 审查或等待审查，然后点击 `Merge pull request`。
9. 合并后可删除临时分支。

最初学习时，个人仓库直接在 `main` 修改也能工作。但养成“修改前建分支，完成后用 PR 检查”的习惯，更接近真实协作流程。

## 9. Issue：把问题变成可执行任务

Issue 不只是“报错”。它适合记录：

- 待办任务
- 内容错误
- 功能建议
- 学习问题
- 可复现的 Bug

一个清晰的 Issue 标题：

```text
补充 API 402 余额不足错误的排查步骤
```

一个清晰的任务描述：

```markdown
## 背景
当前错误表没有覆盖余额不足。

## 需要完成
- 加入 402 状态码
- 说明查看余额的位置
- 提供不泄露密钥的排查方式

## 完成标准
- 新成员可以根据笔记判断问题原因
```

## 10. Fork 与开源协作

`Fork` 会在你的账号下创建别人仓库的副本。常见协作流程：

```text
原作者仓库 → Fork 到我的账号 → 修改 → 向我自己的副本提交
→ 向原作者仓库发起 Pull Request → 原作者审查 → 决定合并或关闭
```

注意：

- Fork 不会自动把修改写回原项目。
- Fork 后的副本可能逐渐落后于原项目。
- 向别人的项目贡献前，应阅读其 `README`、`CONTRIBUTING`、许可证和行为规范。

`Star` 主要是收藏或表达关注，不等于 Fork，也不会创建自己的可修改副本。

## 11. Markdown 常用语法

```markdown
# 一级标题
## 二级标题

**粗体**  *斜体*  `代码`

- 列表项
- 列表项

1. 第一步
2. 第二步

[链接文字](https://example.com)

> 引用内容

```python
print("代码块")
```
```

在 GitHub 的 Issue、Pull Request 和 Markdown 文件中都可以使用这些语法。

## 12. AI 笔记仓库的推荐结构

```text
ai-course-notes/
├── README.md
├── 01-人工智能基础.md
├── 02-DeepSeek-API.md
├── 03-GitHub-网页协作.md
├── 04-Skills与Agent.md
├── 05-复习速查.md
├── examples/
│   ├── deepseek_chat.py
│   └── requirements.txt
├── .env.example
└── .gitignore
```

推荐原则：

- 文件名能表达内容。
- README 作为总入口。
- 每章一个文件，避免所有内容堆在一起。
- 示例代码和笔记分开保存。
- 密钥、缓存和临时输出不进入仓库。

## 13. 提交前安全检查

- [ ] 没有 `.env`、真实 Key、密码或访问令牌。
- [ ] 截图没有暴露账号、邮箱或密钥。
- [ ] 第三方图片、代码和数据允许被分享。
- [ ] 没有上传未经授权的课程原始材料。
- [ ] README 链接能打开。
- [ ] 修改内容与提交说明一致。
- [ ] 仓库可见性符合预期。

## 14. 本章实践任务

1. 创建 `ai-course-notes` 仓库。
2. 上传本套笔记中的至少两个 Markdown 文件。
3. 在 README 中建立目录。
4. 新建一条 Issue：“补充本周学习总结”。
5. 创建分支 `add-weekly-summary`。
6. 添加一个新文件并提交。
7. 发起 Pull Request，检查差异后合并。
8. 回到 Issue，说明任务已完成并关闭。

完成后，仓库中应该同时留下“文件版本”“问题记录”和“合并过程”，形成一套可追踪的学习档案。

## 15. 官方参考

- [GitHub 帐户入门](https://docs.github.com/zh/get-started/onboarding/getting-started-with-your-github-account)
- [创建新仓库](https://docs.github.com/zh/repositories/creating-and-managing-repositories/creating-a-new-repository)
- [关于 Pull Request](https://docs.github.com/zh/pull-requests/collaborating-with-pull-requests/proposing-changes-to-your-work-with-pull-requests/about-pull-requests)
- [关于 Issues](https://docs.github.com/zh/issues/tracking-your-work-with-issues/about-issues)
