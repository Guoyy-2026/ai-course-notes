"""Minimal DeepSeek chat example.

The key is read from the project-level .env file. Never hard-code a real key.
"""

from __future__ import annotations

import os
from pathlib import Path

from dotenv import load_dotenv
from openai import APIConnectionError, APIStatusError, OpenAI


PROJECT_ROOT = Path(__file__).resolve().parent.parent
load_dotenv(PROJECT_ROOT / ".env")

api_key = os.getenv("DEEPSEEK_API_KEY")
if not api_key:
    raise RuntimeError(
        "没有找到 DEEPSEEK_API_KEY。请复制 .env.example 为 .env，并填入自己的密钥。"
    )

client = OpenAI(
    api_key=api_key,
    base_url="https://api.deepseek.com",
)

messages = [
    {"role": "system", "content": "你是一名严谨、耐心的课程助教。"},
    {"role": "user", "content": "请用三句话解释什么是人工智能。"},
]

try:
    response = client.chat.completions.create(
        model="deepseek-flash",
        messages=messages,
        stream=False,
    )
except APIStatusError as exc:
    raise SystemExit(f"API 请求失败，HTTP 状态码：{exc.status_code}") from exc
except APIConnectionError as exc:
    raise SystemExit("连接 API 失败，请检查网络、代理和 base_url。") from exc

answer = response.choices[0].message.content
print(answer or "模型没有返回文本内容。")
