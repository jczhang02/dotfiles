---
name: blog-post
description: Draft a post for JC's blog (chengrui.dev, repo ~/dev/blog) from any working directory, usually about the current project, in JC's research-writing voice. Use when asked to write something up as a blog post (博客, 写成博客, blog post), or to revise a draft post.
---

# Blog post

The blog is an Astro site in `~/dev/blog`. A post is one folder, `src/content/posts/<slug>/`, holding `zh.md` and/or `en.md` and the post's images and videos. Your work ends at a **draft** in that folder; JC reviews it, and you commit, push and deploy only when JC asks (see *Publishing*).

## Steps

1. **Read the syntax.** Read `~/dev/blog/WRITING.md` in full: it is the single source of truth for frontmatter, sections, math, theorems, citations, figures, tables, TikZ, video and footnotes (footnotes show as sidenotes). `src/content/posts/hello-math/zh.md` uses every feature. Done when you know how to write each element the post needs.

2. **Collect the facts** from the current project: problem, method, results with numbers, figures, limitations, and the papers it builds on. Write them down as a plain list, each traced to a file, a result or JC's words. Done when every claim the post will make is on the list; ask JC for missing key facts, and mark the rest `[TODO: ...]` in the draft.

3. **Load the voice.** Invoke the `jc-writing-style` skill and use its *paper* genre (`paper.md`): the blog is written as a research paper section is. Every post has both languages: `zh.md` and `en.md` in the same folder, the English rewritten for the language, not translated sentence by sentence.

4. **Create the post.** In `~/dev/blog`: `bun run new <slug>` and `bun run new <slug> --en`. The slug is short, lowercase, hyphenated English (`fno-burgers`). Fill the frontmatter of both files: `title` (see *Titles*), `description` (one or two sentences, shown as the abstract), `tags` (reuse existing ones: `grep -h '^tags:' src/content/posts/*/*.md`), keep `draft: true`, and set `ai: true`. You write the text, so the post is AI-written, and the flag shows readers an AI badge on the date line. JC alone removes it, once the text has become JC's own.

5. **Bring the assets.** Copy figures and videos into the post folder and link them relatively (`![...](./fig.png)`); the post must not point into the project directory. Prefer SVG for line art and PNG under about 2 MB for plots. A video over 25 MiB needs `bun run media:push` (it uploads to R2): leave that to JC and say so in the report.

6. **Add the citations.** Every `\cite{key}` needs a BibTeX entry in `src/bibliography.bib` (the files are listed under `bibliography` in `lemma.config.mjs`). Reuse an entry that is already there; otherwise add one with correct metadata (from the publisher, DOI or arXiv page), and a key in the style of the others.

7. **Check the build.** Run `bun run build` in `~/dev/blog` (drafts are not published, but they are rendered and checked). Done when the output has no `[mathjax]`, `[cite]`, `[theorems]`, `[tikz]` or `[media]` line for your post. To look at the page, use the dev server if one is running (`bunx astro dev status` gives its URL; drafts appear at `/posts/<slug>/`); one project allows only one dev server, so do not start a second.

8. **Report** to JC: the folder path, that `ai: true` is set, the preview URL (if a dev server runs), the open `[TODO]`s, and any step left to JC (large videos, missing facts).

## Titles

The title is set large in the 46rem column: one desktop line holds about 16 Chinese characters (two Latin letters take the room of one) or about 37 English characters. A title just over one line leaves a word or two alone on the second line. Write each title, in each language, either to fit one line (at most 15 Chinese or 35 English characters) or to fill well into a second (at least 24 Chinese or 55 English characters).

A post that explains one paper is titled `论文阅读: <paper title>` in `zh.md` and `Paper reading: <paper title>` in `en.md`, with the paper's original title in both (en dash in Monge–Ampère). Quote the YAML value, because it contains `: `.

## Dashes

In titles and text, in both languages:

- **En dash** `–` (U+2013) joins the names of different people in a named object: Monge–Ampère, Navier–Stokes, Cauchy–Schwarz, Lax–Milgram. It also marks ranges: 2020–2024, pp. 3–7.
- **Hyphen** `-` joins the parts of one word or one name: well-posed, second-order, non-convex, Lennard-Jones (one person).

Type the `–` character itself: the site leaves `--` as two hyphens (smartypants is off). TeX inside math is unaffected.

## Scope

Write only inside `src/content/posts/<slug>/`, plus the generated `tikz-cache/` files and `src/bibliography.bib` entries your post needs. The site's code, styles and other posts stay as they are; ask JC if the post seems to need a new feature.

## Publishing

Commit, push and deploy go together. Until JC asks for one of them, leave git and deployment untouched. When JC asks for any one (commit, push, deploy, 发布, 上线), do all three in order, on `main`, without asking again:

1. `git add` only the post folder, its `tikz-cache/` files and `src/bibliography.bib`; other changes in the working tree are JC's and stay out of the commit.
2. Commit with a Conventional Commits message (`feat(posts): ...` for a new post, `fix(posts): ...` for a correction), then `git push origin main`.
3. `bun run deploy`. It builds first; stop and report if the build prints a `[mathjax]`, `[cite]`, `[theorems]`, `[tikz]` or `[media]` line for the post.
4. Fetch the live page (`https://chengrui.dev/posts/<slug>/`, and `/en/posts/<slug>/`) and check that it shows the change.

`draft: true` posts are built but not published, so deploying a draft is harmless; to make a post public, JC asks for it and you set `draft: false` in both files before step 1.

Do not open or change the About page content (`src/content/about/`) unless JC asks; see `~/dev/blog/AGENTS.md`.
