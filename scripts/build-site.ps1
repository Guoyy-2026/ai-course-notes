param(
    [string]$Repository = "Guoyy-2026/ai-course-notes"
)

$ErrorActionPreference = "Stop"
$ProjectRoot = if ($PSScriptRoot) {
    Split-Path -Parent $PSScriptRoot
} else {
    (Get-Location).Path
}
$OutputPath = Join-Path $ProjectRoot "index.html"

$documents = @(
    @{
        Id = "lesson-01"
        File = "01-人工智能基础.md"
        Index = "01"
        Lesson = "第 1 课"
        Date = "2026 年 11 月 16 日"
        Title = "人工智能基础理论"
        Summary = "从概念关系、发展脉络和学习流程出发，建立人工智能的整体认知。"
        Tag = "FOUNDATIONS"
    },
    @{
        Id = "lesson-02"
        File = "02-DeepSeek-API.md"
        Index = "02"
        Lesson = "第 2 课（上）"
        Date = "2026 年 11 月 30 日"
        Title = "DeepSeek API 与模型连接"
        Summary = "掌握 API Key、兼容客户端配置、最小调用示例和常见错误排查。"
        Tag = "MODEL API"
    },
    @{
        Id = "lesson-03"
        File = "03-GitHub-网页协作.md"
        Index = "03"
        Lesson = "第 2 课（下）"
        Date = "2026 年 11 月 30 日"
        Title = "GitHub 网站与网页协作"
        Summary = "从创建仓库和上传文件，到 Commit、Issue、分支和 Pull Request。"
        Tag = "COLLABORATION"
    },
    @{
        Id = "lesson-04"
        File = "04-Skills与Agent.md"
        Index = "04"
        Lesson = "第 3 课"
        Date = "2026 年 12 月 7 日"
        Title = "Skills 与 Agent"
        Summary = "理解 Agent 调用 Skill 的原理，并按类别查找常用 Skill。"
        Tag = "AGENT SKILLS"
    },
    @{
        Id = "lesson-05"
        File = "05-土壤与树体养分分析Skill实战.md"
        Index = "05"
        Lesson = "第 4 课"
        Date = "2026 年 12 月 14 日"
        Title = "土壤与树体养分分析 Skill 实战"
        Summary = "用 vegan 完成组成数据转换、多元统计、可重复性验证和受限结论。"
        Tag = "SKILL PRACTICE"
    },
    @{
        Id = "review"
        File = "06-复习速查.md"
        Index = "06"
        Lesson = "课程复习"
        Date = "10 分钟总复习"
        Title = "复习速查与自测"
        Summary = "用知识链、术语卡、错误码和自测题快速回顾全部课程。"
        Tag = "RECAP"
    },
    @{
        Id = "learning-progress"
        File = "学习进度清单.md"
        Index = "07"
        Lesson = "实践清单"
        Date = "可持续更新"
        Title = "学习进度清单"
        Summary = "逐项检查概念理解、API、GitHub、Skills 与可复现数据分析能力。"
        Tag = "CHECKLIST"
    }
)

$articleBuilder = [System.Text.StringBuilder]::new()

foreach ($document in $documents) {
    $filePath = Join-Path $ProjectRoot $document.File
    if (-not (Test-Path -LiteralPath $filePath)) {
        throw "Missing note source: $($document.File)"
    }

    Write-Host "Registering $($document.File)..."

    $article = @"
        <section class="section-block note-article section-anchor" id="$($document.Id)">
          <header class="chapter-header">
            <div class="chapter-index">$($document.Index)</div>
            <div class="chapter-heading">
              <div class="eyebrow">$($document.Tag) · $($document.Date)</div>
              <h2>$($document.Title)</h2>
              <p>$($document.Summary)</p>
            </div>
            <div class="chapter-meta">
              <span>$($document.Lesson)</span>
              <a href="$($document.File)" target="_blank" rel="noreferrer">查看 Markdown ↗</a>
            </div>
          </header>
          <div class="chapter-layout">
            <aside class="article-toc" aria-label="$($document.Title)目录">
              <span>本节目录</span>
              <nav></nav>
            </aside>
            <div class="markdown-body" data-markdown="$($document.File)">
              <div class="markdown-loading">正在加载完整笔记…</div>
            </div>
          </div>
        </section>
"@
    [void]$articleBuilder.AppendLine($article)
}

$articlesHtml = $articleBuilder.ToString()

$template = @'
<!doctype html>
<html lang="zh-CN">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <meta
      name="description"
      content="人工智能课程完整网页笔记：基础理论、DeepSeek API、GitHub、Skills、复习与学习清单。"
    />
    <meta name="theme-color" content="#15213b" />
    <title>人工智能课程笔记｜完整网页版</title>
    <link rel="stylesheet" href="assets/katex/katex.min.css" />
    <link rel="stylesheet" href="assets/styles.css" />
  </head>
  <body>
    <div class="reading-progress" aria-hidden="true">
      <span id="reading-progress-bar"></span>
    </div>

    <aside class="sidebar reader-sidebar" id="sidebar">
      <a class="brand" href="#overview" aria-label="返回完整笔记首页">
        <span class="brand-mark" aria-hidden="true"><span>AI</span></span>
        <span class="brand-copy">
          <strong>AI 课程全集</strong>
          <small>One Page · 2026</small>
        </span>
      </a>

      <nav class="side-nav" aria-label="完整笔记目录">
        <a class="nav-link active" href="#overview">
          <span class="nav-number">00</span><span>学习总览</span>
        </a>
        <a class="nav-link" href="#lesson-01">
          <span class="nav-number">01</span><span>人工智能基础</span>
        </a>
        <a class="nav-link" href="#lesson-02">
          <span class="nav-number">02</span><span>DeepSeek API</span>
        </a>
        <a class="nav-link" href="#lesson-03">
          <span class="nav-number">03</span><span>GitHub 协作</span>
        </a>
        <a class="nav-link" href="#lesson-04">
          <span class="nav-number">04</span><span>Skills 与 Agent</span>
        </a>
        <a class="nav-link" href="#lesson-05">
          <span class="nav-number">05</span><span>养分分析实战</span>
        </a>
        <a class="nav-link" href="#review">
          <span class="nav-number">06</span><span>复习速查</span>
        </a>
        <a class="nav-link" href="#learning-progress">
          <span class="nav-number">07</span><span>学习进度</span>
        </a>
      </nav>

      <div class="sidebar-note">
        <span class="note-icon" aria-hidden="true">✓</span>
        <div>
          <strong>单页完整版</strong>
          <p>全部课程按顺序排在当前页面，无需逐篇打开。</p>
        </div>
      </div>

      <div class="sidebar-links">
        <a href="https://github.com/Guoyy-2026/ai-course-notes" target="_blank" rel="noreferrer">GitHub 仓库</a>
        <a href="人工智能课程笔记.pdf">PDF 打印版</a>
        <a href="README.md">README</a>
      </div>
    </aside>

    <div class="page-shell">
      <header class="topbar">
        <button
          class="icon-button menu-button"
          id="menu-button"
          type="button"
          aria-label="打开目录"
          aria-controls="sidebar"
          aria-expanded="false"
        ><span></span><span></span><span></span></button>
        <div class="topbar-title">
          <span class="status-dot"></span>
          <span>人工智能课程笔记 · 完整网页版</span>
        </div>
        <div class="topbar-actions">
          <button
            class="icon-button"
            id="theme-toggle"
            type="button"
            aria-label="切换深色模式"
            title="切换深色模式"
          ><span class="theme-icon" aria-hidden="true">◐</span></button>
          <button class="print-button" id="print-button" type="button">打印 / PDF</button>
        </div>
      </header>

      <main class="reader-main">
        <section class="hero section-anchor reader-hero" id="overview">
          <div class="hero-copy">
            <div class="eyebrow light">AI COURSE NOTES · COMPLETE EDITION</div>
            <h1>所有笔记，<br />都在这一页。</h1>
            <p class="hero-lead">
              从人工智能基础、DeepSeek API、GitHub 协作，到 Skills 与 Agent。
              课程正文、复习自测和学习清单已按学习顺序合并，向下滚动即可连续阅读。
            </p>
            <div class="hero-actions">
              <a class="primary-button" href="#lesson-01">从头阅读 <span>↓</span></a>
              <a class="ghost-button" href="#lesson-05">直达技能实战</a>
            </div>
          </div>
          <div class="reader-overview">
            <span>完整阅读路线</span>
            <ol>
              <li><strong>01</strong> 建立人工智能基础认知</li>
              <li><strong>02</strong> 用 API 连接模型</li>
              <li><strong>03</strong> 用 GitHub 保存协作</li>
              <li><strong>04</strong> 用 Skills 扩展 Agent</li>
              <li><strong>05</strong> 完成养分分析 Skill 实战</li>
              <li><strong>06</strong> 复习、自测与实践</li>
            </ol>
          </div>
          <div class="hero-stats">
            <div class="stat"><strong>4</strong><span>次课程</span></div>
            <div class="stat"><strong>6</strong><span>份完整笔记</span></div>
            <div class="stat"><strong>1</strong><span>个阅读页面</span></div>
            <div class="stat"><strong>∞</strong><span>持续更新</span></div>
          </div>
        </section>

__ARTICLES__

        <section class="reader-end">
          <div>
            <div class="eyebrow">END OF NOTES</div>
            <h2>已经读完全部课程</h2>
            <p>可继续回到任意章节复习，或下载 PDF、查看仓库源文件。</p>
          </div>
          <div class="reader-end-actions">
            <a class="primary-button" href="#overview">回到顶部 ↑</a>
            <a class="ghost-button" href="人工智能课程笔记.pdf">下载 PDF</a>
          </div>
        </section>
      </main>

      <footer>
        <span>人工智能课程笔记 · 单页完整版</span>
        <span>最后整理：2026-12-15</span>
        <a href="#overview">回到顶部 ↑</a>
      </footer>
    </div>

    <div class="sidebar-backdrop" id="sidebar-backdrop"></div>
    <div class="toast" id="toast" role="status" aria-live="polite">已复制</div>
    <script src="assets/katex/katex.min.js"></script>
    <script src="assets/marked.umd.js"></script>
    <script src="assets/app.js"></script>
    <script src="assets/reader.js"></script>
  </body>
</html>
'@

$output = $template.Replace("__ARTICLES__", $articlesHtml)
[IO.File]::WriteAllText($OutputPath, $output, [Text.UTF8Encoding]::new($false))
Write-Host "Built $OutputPath"
