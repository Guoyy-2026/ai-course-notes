(() => {
  const articles = [...document.querySelectorAll(".note-article")];
  const storageKey = "ai-course-notes-complete-checklist";

  const readProgress = () => {
    try {
      return JSON.parse(window.localStorage.getItem(storageKey) || "{}");
    } catch {
      return {};
    }
  };

  const saveProgress = (progress) => {
    try {
      window.localStorage.setItem(storageKey, JSON.stringify(progress));
    } catch {
      // The checklist still works without persistent browser storage.
    }
  };

  const escapeHtml = (value) =>
    value
      .replaceAll("&", "&amp;")
      .replaceAll("<", "&lt;")
      .replaceAll(">", "&gt;");

  // Marked treats the backslash in LaTeX delimiters as an escape. Protect the
  // formulas first, then restore them for MathJax after Markdown rendering.
  const protectMath = (markdown) => {
    const formulas = [];
    const storeFormula = (formula) => {
      const token = `CODEXMATHPLACEHOLDER${formulas.length}END`;
      formulas.push(formula);
      return token;
    };

    const protectedMarkdown = markdown
      .replace(/\\\[([\s\S]*?)\\\]/g, (_, formula) =>
        storeFormula(`\\[${formula}\\]`),
      )
      .replace(/\\\(([\s\S]*?)\\\)/g, (_, formula) =>
        storeFormula(`\\(${formula}\\)`),
      );

    return {
      markdown: protectedMarkdown,
      restore(html) {
        return formulas.reduce(
          (result, formula, index) => {
            const displayMode = formula.startsWith("\\[");
            const tex = displayMode
              ? formula.slice(2, -2)
              : formula.slice(2, -2);
            const rendered = window.katex
              ? window.katex.renderToString(tex, {
                  displayMode,
                  throwOnError: false,
                  strict: false,
                })
              : `<span class="math-fallback">${escapeHtml(tex)}</span>`;
            return result.replace(
              `CODEXMATHPLACEHOLDER${index}END`,
              rendered,
            );
          },
          html,
        );
      },
    };
  };

  const prepareArticleContent = (article, content) => {
    content.querySelectorAll("table").forEach((table) => {
      const wrapper = document.createElement("div");
      wrapper.className = "table-scroll";
      table.parentNode.insertBefore(wrapper, table);
      wrapper.appendChild(table);
    });

    const toc = article.querySelector(".article-toc");
    const tocNav = toc?.querySelector("nav");
    const headings = [...content.querySelectorAll("h2, h3")];

    headings.forEach((heading, index) => {
      heading.id = `${article.id}-section-${index + 1}`;

      if (!tocNav || heading.tagName !== "H2") return;
      const link = document.createElement("a");
      link.href = `#${heading.id}`;
      link.textContent = heading.textContent.trim();
      tocNav.appendChild(link);
    });

    if (toc && headings.filter((heading) => heading.tagName === "H2").length === 0) {
      toc.hidden = true;
    }

    content.querySelectorAll('a[href^="http"]').forEach((link) => {
      link.target = "_blank";
      link.rel = "noreferrer";
    });
  };

  const renderArticle = async (article) => {
    const content = article.querySelector(".markdown-body[data-markdown]");
    if (!content || !window.marked) return;

    const source = content.dataset.markdown;
    try {
      const response = await fetch(source, { cache: "no-cache" });
      if (!response.ok) {
        throw new Error(`HTTP ${response.status}`);
      }

      let markdown = await response.text();
      markdown = markdown.replace(/^\s*#\s+[^\n]+\n/, "");

      const protectedContent = protectMath(markdown);
      const html = window.marked.parse(protectedContent.markdown, {
        gfm: true,
        breaks: false,
      });

      content.innerHTML = protectedContent.restore(html);
      prepareArticleContent(article, content);
    } catch (error) {
      content.innerHTML = `
        <div class="markdown-error">
          <strong>笔记加载失败</strong>
          <p>无法读取 ${escapeHtml(source)}。请刷新页面，或直接打开对应的 Markdown 文件。</p>
        </div>
      `;
      console.error(`Failed to render ${source}`, error);
    }
  };

  const initializeChecklist = () => {
    const checklist = document.querySelector(
      "#learning-progress .markdown-body",
    );
    if (!checklist) return;

    const boxes = [...checklist.querySelectorAll('input[type="checkbox"]')];
    const progress = readProgress();

    boxes.forEach((box, index) => {
      box.disabled = false;
      box.checked = Boolean(progress[index]);
      box.setAttribute("aria-label", `学习进度第 ${index + 1} 项`);
      box.addEventListener("change", () => {
        progress[index] = box.checked;
        saveProgress(progress);
      });
    });
  };

  Promise.allSettled(articles.map(renderArticle)).then(initializeChecklist);
})();
