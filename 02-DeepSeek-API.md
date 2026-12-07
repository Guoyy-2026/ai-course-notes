# 02 DeepSeek API

## 本章目标

1. 分清 ChatGPT、DeepSeek API 和 API Key 的关系。
2. 安全保存密钥，不把秘密写进代码。
3. 使用 Python 调用一次 DeepSeek 对话接口。
4. 能解释常见错误并独立排查。

## 1. 先纠正概念

### API Key 不是“ChatGPT 登录密码”

| 对比项 | ChatGPT 网页/应用 | DeepSeek API |
| --- | --- | --- |
| 主要用途 | 面向用户的聊天产品 | 面向程序的模型调用接口 |
| 操作方式 | 用账户登录网页或客户端 | 在请求头中携带 API Key |
| 身份凭证 | 登录会话 | Bearer Token / API Key |
| 是否可直接登录 ChatGPT | DeepSeek Key 不可以 | 不涉及 ChatGPT 登录 |

DeepSeek API 与 OpenAI API 的调用格式兼容，因此可以使用 OpenAI SDK，也可以在一些支持“自定义 API 地址”的客户端中配置 DeepSeek。这表示**接口格式兼容**，不表示 DeepSeek API Key 获得了 ChatGPT 账号权限。

## 2. 一次 API 请求包含什么

```text
程序
  ↓ 携带 base_url、API Key、模型名、消息
DeepSeek API 服务器
  ↓ 鉴权、调用模型、生成结果
程序
  ↓ 解析回答、显示或继续处理
```

| 要素 | 作用 | 示例 |
| --- | --- | --- |
| `base_url` | 请求发往哪个 API 服务 | `https://api.deepseek.com` |
| `api_key` | 证明调用者身份 | 从环境变量读取，不写死 |
| `model` | 选择要调用的模型 | 以官方当前模型列表为准 |
| `messages` | 角色与对话内容 | system、user、assistant |
| `stream` | 是否边生成边返回 | 初学先用 `false` |

消息角色：

- `system`：设定角色、边界和回答规则。
- `user`：用户提出的任务或问题。
- `assistant`：模型之前的回答；用于多轮对话上下文。

## 3. 标准操作流程

### 第一步：创建 API Key

1. 登录 DeepSeek 开放平台。
2. 进入 API Keys 页面。
3. 创建一个用途明确的 Key，例如 `course-notes-local`。
4. 只在创建时保存完整密钥。
5. 不截图、不发送给他人、不写进公开仓库。

真实密钥通常以 `sk-` 开头，但不要仅凭前缀判断安全性；任何看起来像密钥的长字符串都不应公开。

### 第二步：保存到本地环境变量

在项目根目录创建 `.env`：

```dotenv
DEEPSEEK_API_KEY=替换成你自己的_API_Key
```

项目中的 `.env.example` 只展示格式，可以提交；真实的 `.env` 必须被 `.gitignore` 排除。

也可以在 PowerShell 中临时设置：

```powershell
$env:DEEPSEEK_API_KEY = Read-Host "请输入 DeepSeek API Key"
```

关闭当前终端后，临时环境变量可能失效。持久设置的命令容易把密钥写进终端历史或 Shell 配置，初学者更建议使用本地 `.env`。

### 第三步：安装依赖

```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
py -m pip install -r .\examples\requirements.txt
```

如果 PowerShell 提示禁止运行脚本，可以重新打开普通终端，或在教师指导下检查执行策略；不要直接关闭整台机器的安全策略。

### 第四步：运行示例

```powershell
py .\examples\deepseek_chat.py
```

预期结果：终端打印模型对“请用三句话解释什么是人工智能。”的回答。

## 4. 最小 Python 示例

```python
import os

from dotenv import load_dotenv
from openai import OpenAI

load_dotenv()

api_key = os.getenv("DEEPSEEK_API_KEY")
if not api_key:
    raise RuntimeError("没有找到 DEEPSEEK_API_KEY，请检查 .env")

client = OpenAI(
    api_key=api_key,
    base_url="https://api.deepseek.com",
)

response = client.chat.completions.create(
    model="deepseek-flash",
    messages=[
        {"role": "system", "content": "你是一名严谨的课程助教。"},
        {"role": "user", "content": "请用三句话解释什么是人工智能。"},
    ],
    stream=False,
)

print(response.choices[0].message.content)
```

### 逐行理解

1. `load_dotenv()` 读取本地 `.env`。
2. `os.getenv(...)` 从环境变量取密钥。
3. `OpenAI(...)` 创建客户端，但 `base_url` 指向 DeepSeek。
4. `chat.completions.create(...)` 发起对话请求。
5. `response.choices[0].message.content` 取出第一条回答的文本。

### 模型名称说明

截至本笔记整理日期，DeepSeek 官方首次调用示例使用 `deepseek-flash`。模型名称和可用模型会变化，正式使用前应查看官方“模型与价格”页面，不要把旧示例当作永久配置。

## 5. 把回答变成程序可用的数据

### 方法一：要求固定格式

```python
messages = [
    {
        "role": "system",
        "content": "你是信息抽取器，只输出 JSON，不要输出 Markdown。",
    },
    {
        "role": "user",
        "content": (
            "从下列文字中提取 title 和 summary，输出 "
            '{"title": "...", "summary": "..."}。\\n'
            "人工智能是研究如何让机器表现出智能行为的技术领域。"
        ),
    },
]
```

即使要求 JSON，也要在程序中捕获解析失败，不能默认模型一定输出合法格式。

### 方法二：多轮对话

每次请求都携带需要保留的对话消息：

```python
messages.append({"role": "assistant", "content": answer})
messages.append({"role": "user", "content": "请把它压缩成一句话。"})
```

API 通常是无状态的，服务端不会自动帮你保存上一轮对话。上下文需要由你的程序管理和发送。

## 6. Token、费用与限制

- 输入和输出都可能消耗 token。
- 上下文越长，请求通常越慢、成本越高。
- 不要不加筛选地把整本书粘贴给模型。
- 先压缩材料、分段处理，再用结构化摘要合并。
- 创建单独的学习密钥并设置预算，定期检查用量。

成本估算应在官方平台查看当期价格，本笔记不记录可能快速变化的价格数字。

## 7. 常见错误排查

| 现象 | 可能原因 | 排查方向 |
| --- | --- | --- |
| 401 / 未授权 | Key 缺失、错误、已撤销 | 检查环境变量是否加载、Key 是否完整 |
| 402 / 余额不足 | 账户额度不足 | 查看账户余额与计费状态 |
| 400 / 请求错误 | 模型名、参数或消息格式错误 | 对照官方示例逐项检查 |
| 429 / 请求过多 | 触发频率或并发限制 | 降低频率、增加退避等待 |
| 5xx / 服务错误 | 服务端临时异常 | 指数退避后重试，并检查状态页 |
| 连接超时 | 网络、代理、DNS | 先测试网络，再检查代理设置 |
| 输出被截断 | 达到最大输出长度 | 缩短任务或调整输出参数 |
| 内容不一致 | 生成具有随机性 | 降低随机性、固定格式、加入校验 |

### 安全日志

记录错误时只保存状态码和错误类型，不要保存：

- 完整 API Key
- `.env` 文件内容
- 未经处理的个人隐私数据
- 不应公开的业务材料

## 8. 安全清单

- [ ] 真实 Key 只存在本地 `.env` 或安全的密钥管理系统。
- [ ] `.env` 已加入 `.gitignore`。
- [ ] 前端代码中没有密钥。
- [ ] 公开截图前已遮挡 Key。
- [ ] 每个项目使用独立 Key，方便撤销。
- [ ] 设置了合理的用量提醒或预算。
- [ ] 密钥泄露后已立即旋转。
- [ ] 发送给模型的内容不含不必要的敏感信息。

## 9. 本章练习

### 练习 A：完成第一次调用

把示例提示词改成：

```text
请把“数据、特征、标签、模型、训练、推理”整理成一张对照表，
每个词给出一个生活化例子。
```

### 练习 B：做一次安全排查

故意把环境变量名改成错误名称，观察报错信息。确认你能在不输出真实 Key 的情况下定位问题。

### 练习 C：结构化输出

让模型从一段课程介绍中提取：

- 课程名称
- 三个关键词
- 一句话摘要

要求只输出 JSON，并在 Python 中使用 `json.loads` 解析。思考：解析失败时应该怎样处理？

## 官方参考

- [DeepSeek API 首次调用](https://api-docs.deepseek.com/zh-cn/)
- [DeepSeek 模型与价格](https://api-docs.deepseek.com/zh-cn/quick_start/pricing)
