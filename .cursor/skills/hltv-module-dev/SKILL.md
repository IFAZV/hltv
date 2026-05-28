---
name: hltv-module-dev
description: >-
  Runs HLTV per-table vertical slice (F→B→R→T) on feature/* branches from master.
  Use when user says 开发新模块, 竖切, 新模块, or F/B/R/T for team/player/tournament/matches.
  For fix/* or update/* on existing modules — read git-workflow.md (skill-status 未调用).
---

# HLTV 模块开发（竖切）

> 架构、API、Result 见 `.cursor/rules/hltv-core.mdc`。
> **Git**（`feature/*`、`fix/*`、`update/*`、合 master）见 [git-workflow.md](git-workflow.md)。
> **触发**：**新表竖切** / 「开发新模块」→ 本 skill；**修 bug / 增强旧模块** → [git-workflow.md](git-workflow.md)（见 `hltv-skill-status.mdc`）。

## Quick start

**先判断任务类型：**

| 任务 | 分支 | 跟进步骤 |
|------|------|----------|
| **新模块竖切** | `feature/{表名}` | 下文 F→B→R→T + 进度文件 |
| **修 bug** | `fix/{scope}-{简述}` | [git-workflow.md](git-workflow.md)；`fix(scope):`；**不**走竖切全流程 |
| **增强旧模块** | `update/{scope}-{简述}` | [git-workflow.md](git-workflow.md)；`feat(scope):` 等；**不**走竖切全流程 |

### 新模块（feature）

1. 确认阶段与表依赖 → [roadmap.md](roadmap.md)
2. `git checkout master && git pull` → `git checkout -b feature/{表名}`
3. 创建 `docs/temp/{表名}-module-progress.md`（[progress-template.md](progress-template.md)）
4. 按序 **F → B → R → T**

### 修 bug（fix）

1. `git checkout master && git pull` → `git checkout -b fix/{scope}-{简述}`
2. 改代码、自测、`fix(scope): …` 提交
3. 合入 `master` → checklist「合并前（fix / update）」

### 增强旧模块（update）

1. `git checkout master && git pull` → `git checkout -b update/{scope}-{简述}`
2. 改代码、自测、`feat(scope): …`（或 `refactor`）提交
3. 合入 `master` → checklist「合并前（fix / update）」

「前端 → 后端」**仅指 feature 竖切**。`team` 后端已在 master；**新模块**（`player` 起）严格执行 F/B/R/T。

---

## F. 前端（不依赖数据库）

| 步 | 内容 |
|----|------|
| F1 | 页面、`components.js` |
| F2 | API 路径与 `Result` / `data` 契约（core §2.4、§2.5） |
| F3 | Mock + 加载/空/错态 |
| F4 | `fetch` 与渲染 |

- F 阶段**不改** `NginxSimulationFilter`；友好 URL 写入导航与页内链接。

---

## B. 后端（自下而上，不跳层）

| 步 | 内容 |
|----|------|
| B1 | 种子数据（`insert_{表名}_data.sql`） |
| B2 | `entity` |
| B3 | `dao` + Mapper XML |
| B4 | `vo` |
| B5 | `service` |
| B6 | `controller`（`/list` 先于 `/{主键}`） |

---

## R. 模拟路由（B6 之后）

- 在 `NginxSimulationFilter` / nginx 注册友好 URL；自测页面 + `/hltv/api/{表名}/...`（core §2.3）。

---

## T. 联调

- `USE_MOCK`（若有）→ 真实 API；校验 `success` / `msg` / `data` 与路由。
- 通过后按 [checklist.md](checklist.md)「合并前（feature）」squash 合入 `master`（步骤见 [git-workflow.md](git-workflow.md)）。

---

## Git 与进度文件（摘要）

> 全文：[git-workflow.md](git-workflow.md)

- **feature（大交付）**：进度文件 → backup tag → squash → 删分支。
- **fix / update（小交付）**：无进度文件、无 backup tag → merge → 删分支。

---

## 禁止

- 跳过 `team` 直接做 `player_match_stat`（见 roadmap）
- 全项目「先做完所有前端」
- `Controller` 做页面路由
- 新 API 仿照 `AlphaController`（`/test/**`）
- 在 `feature/A` 上开发模块 B
- 旧模块小改用 `feature/{表名}`（应用 `update/*`）

---

## 检查清单（摘要）

见 [checklist.md](checklist.md)。

- **开 feature**：`feature/{表名}`、依赖数据、进度文件
- **开 fix / update**：无进度文件；分支与 commit type 一致
- **合并 feature**：T 通过、backup tag、squash → master
- **合并 fix / update**：自测、merge → master
