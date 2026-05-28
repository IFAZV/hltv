---
name: hltv-module-dev
description: >-
  Runs HLTV per-table vertical slice (F→B→R→T), short-lived feature/fix branches
  from master, and docs/temp progress files. Use immediately when the user says 开发新模块.
  Also use for 竖切, 新模块, 联调, or player/team/tournament/matches module work.
---

# HLTV 模块开发（竖切）

> 架构、API、Result、代码约定见 `.cursor/rules/hltv-core.mdc`。
> **触发**：用户说「**开发新模块**」或做某张表的模块开发时，须应用本 skill（core §四）。
> **可见性**：每条回复首行须符合 `hltv-skill-status.mdc`（`[Skill] hltv-module-dev` 或 `[Skill] 未调用`）。

## Quick start

1. 确认当前任务属于**单表竖切**（见 [roadmap.md](roadmap.md) 阶段与表依赖）。
2. 从 `master` 拉 **`feature/{表名}`**（表名小写）；维护 `docs/temp/{表名}-module-progress.md`（模板见 [progress-template.md](progress-template.md)）。
3. 在当前分支内按序：**F → B → R → T**（勿跳步）。

| 层级 | 问题 | 顺序 |
|------|------|------|
| 项目整体 | 先做哪个模块？ | 表依赖与阶段路线图 → [roadmap.md](roadmap.md) |
| 单次竖切 | 本分支内先做啥？ | F → B → R → T（下文） |

「前端 → 后端」**仅指单次竖切**，不是全项目先做完所有前端。`team` 后端已提前完成；**新模块**（`player` 起）严格执行 F/B/R/T。

---

## F. 前端（不依赖数据库）

| 步 | 内容 | 
|----|------|
| F1 | 页面、`components.js` |
| F2 | API 路径与 `Result` / `data` 契约（对齐 core §2.4、§2.5） |
| F3 | Mock + 加载/空/错态 |
| F4 | `fetch` 与渲染 |

- 不改 `NginxSimulationFilter`；友好 URL 写入导航与页内链接。
- 页面/API 对接状态写在进度文件，勿在本 skill 维护全局现状表。

---

## B. 后端（自下而上，不跳层）

| 步 | 内容 |
|----|------|
| B1 | 种子数据（如 `insert_{表名}_data.sql`） |
| B2 | `entity` |
| B3 | `dao` + Mapper XML |
| B4 | `vo` |
| B5 | `service` |
| B6 | `controller`（`/list` 先于 `/{主键}`） |

---

## R. 模拟路由（B6 之后）

- 在 `NginxSimulationFilter`（本地）/ nginx（生产）注册本模块友好 URL。
- 自测：页面路径 + `/hltv/api/{表名}/...`。

Filter 注册时机与路径原则见 core §2.3。

---

## T. 联调

- `USE_MOCK`（若有）→ 真实 API。
- 校验 `success` / `msg` / `data` 与友好 URL。
- 通过后合并；合并前走 [checklist.md](checklist.md)「合并前」。

---

## Git 与进度文件

> 完整分支 / 提交 / 合并规则见 [docs/git-workflow.md](../../../docs/git-workflow.md)。

- 新模块：`git checkout master && git pull` → `git checkout -b feature/{表名}`。一分支只做本表竖切。
- 修已有模块：从 `master` 拉 `fix/{scope}-{简述}`；commit 的 **scope** 用表名（如 `team`、`index`）。
- 进度文件：`docs/temp/{表名}-module-progress.md`；建分支后创建，**squash 合入 master 前删除**。
- T 通过后 **squash 合入 `master`**，删除 `feature/*`；禁止向多个长期分支 cherry-pick。
- `team` 已基本完成可不建进度文件；助手维护新模块进度。

阶段与临时开发分支见 [roadmap.md](roadmap.md)。

---

## 禁止

- 跳过 `team` 直接做 `player_match_stat` 等深层从表（见 roadmap 表依赖）。
- 全项目「先做完所有前端」。
- `Controller` 承担业务页路由。
- 新 API 仿照 `AlphaController`（`/test/**`）。

---

## 检查清单（摘要）

完整清单见 [checklist.md](checklist.md)。

- **开模块**：`feature/{表名}` 从 master；依赖表有数据；创建进度文件。
- **竖切中**：F 不改 Filter → B 不跳层 → R 在 Controller 后 → T 验 API 与路由。
- **合并前**：不混无关表；删进度文件；API 符合 core。
