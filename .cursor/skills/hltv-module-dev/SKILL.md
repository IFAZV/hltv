---
name: hltv-module-dev
description: >-
  HLTV module dev (feature/*, update/*). Read learning-mode.md first: on=按层推进, off=老模式一次 F→B→R→T.
  Toggle: 开启/关闭学习模式. Triggers: 开发新模块, 开发某模块, F/B/R/T. fix/* → git-workflow.md.
---

# HLTV 模块开发（竖切）

> 架构、API、Result 见 `.cursor/rules/hltv-core.mdc`。
> **Git**（`feature/*`、`fix/*`、提交、合 master）见 [git-workflow.md](git-workflow.md)。
> **触发**：**新表竖切** / 「开发新模块」「开发某模块」→ 本 skill；**仅修 bug** → [git-workflow.md](git-workflow.md)（见 `hltv-skill-status.mdc`）。

## 开发模式（先读开关）

**任务开始前必须 Read** [learning-mode.md](learning-mode.md) 中的 `learningMode`（`on` | `off`）。

| 用户口令（随时可改开关） | Agent 动作 |
|--------------------------|------------|
| **开启学习模式** / **打开学习模式** | 将 `learningMode` 设为 `on`，回复确认 |
| **关闭学习模式** / **老模式** / **交付模式** | 设为 `off`，回复确认 |

当前模式由回复**第 1 行** `[学习模式] 开启|关闭` 展示（第 2 行空行后与 `[Skill]` 分行，见 `hltv-skill-status.mdc`）。

---

### 学习模式 `on`：按层推进

**禁止**在未明确要求时一次性做完 F→B→R→T 或跨层实现。

| 用户说法 | 只做 | 禁止 |
|----------|------|------|
| **开发某模块** / **开发新模块** | **模块启动**（下） | 写业务代码（除非同句指定层/步） |
| **开发 F** / **F1**…**F4** | 仅该层或该步 | 未点名的其它层 |
| **开发 B** / **B1**…**B6** | 仅该层或该步 | 未点名的其它层 |
| **开发 R** / **开发 T** | 仅 R 或 T | 顺带补其它层 |

**模块启动**（`on` 且用户说「开发某模块」）：roadmap → 建分支 → 进度文件（契约/URL **规划**）→ 列出 F/B/R/T，**等待指定层**。

每完成一层/一步：更新进度勾选 → 说明产出与建议下一步 → **停止**。

---

### 交付模式 `off`：老模式（一次竖切）

| 用户说法 | Agent 行为 |
|----------|------------|
| **开发新模块** / **开发某模块** | 模块启动后，按序 **F → B → R → T** 推进（本对话内尽量完成全部未完成步，除非用户打断或范围过大需分次说明） |
| **开发 F** / **B** / **R** / **T**（点名） | 仍只做该层/步（与 `on` 相同）；完成后可问是否继续下一层 |

**模块启动**（`off`）：同学习模式 1～3 步，随后**继续实现**尚未完成的 F/B/R/T，不刻意停在规划阶段。

---

## Quick start

**先判断任务类型：**

| 任务 | 分支 | 跟进步骤 |
|------|------|----------|
| **新模块竖切** | `feature/{表名}` | `on`：启动后逐层；`off`：一次 **F → B → R → T** |
| **增强旧模块** | `update/{scope}-{简述}` | 同上，范围限于该能力 |
| **修 bug** | `fix/{scope}-{简述}` | 只改相关代码 + [git-workflow.md](git-workflow.md) |

### 新模块（feature）

1. Read [learning-mode.md](learning-mode.md)
2. 「开发某模块」→ `on` 仅启动；`off` 启动 + 按序做完 F/B/R/T
3. 「开发 F / B / …」→ 只实现该层/步（两种模式相同）
4. 全部步骤完成且用户要求合并 → [checklist.md](checklist.md)「合并前（feature）」

### 增强（update）

1. `git checkout master && git pull` → `git checkout -b update/{scope}-{简述}`
2. `on`：「开发 xxx」→ 仅启动；点名层 → 只做该层
3. `off`：「开发 xxx」→ 启动 + 该能力相关的 F/B/R/T 一次做完
4. 合入 `master` → 见 [git-workflow.md](git-workflow.md) 与 [checklist.md](checklist.md)「合并前（update）」

### 修已有模块（fix）

1. `git checkout master && git pull` → `git checkout -b fix/{scope}-{简述}`
2. 改代码、自测、`fix(scope): …` 提交（小改可一次完成；若用户说「只改 service」则遵守按层规则）
3. 合入 `master` → 见 [git-workflow.md](git-workflow.md) 与 [checklist.md](checklist.md)「合并前（fix）」

竖切顺序仍为 **F → B → R → T**。`on` 时默认**一次对话只推进用户点名的层/步**；`off` 时「开发某模块」可连续推进各层。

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

- **feature**：进度文件 → squash 合 master → 删分支与进度文件。
- **update**：无进度文件 → merge 合 master → 删 update 分支。
- **fix**：无进度文件 → merge 合 master → 删 fix 分支。
- **chore**：独立分支 → merge 合 master → 删 chore 分支。

---

## 待解决问题文档（开发者手动维护）

与竖切**临时**进度文件区分：本系列文档**长期保留**，合 `master` **不删除**；由**开发者手动**增删改（Agent 仅在用户明确要求「记入待办 / issues」时协助编辑，不主动批量创建或清空）。

### 与进度文件的分工

| | `docs/temp/{表名}-module-progress.md` | `docs/issues/{scope}.md` |
|--|--------------------------------------|---------------------------|
| 用途 | 当前 **feature 竖切** F/B/R/T 与契约 | 跨分支 **已知问题 / 技术债 / 未排期** |
| 谁写 | 竖切过程中 Agent + 开发者 | **开发者手动**为主 |
| 生命周期 | 合 master 前**删除** | **永久**（已解决条目移至「已解决」表） |
| 命名 | 表名：`player-module-progress.md` | scope：`player.md` |

### 路径与命名

- **目录**：`docs/issues/`
- **文件名**：`{scope}.md`（小写，与 commit scope、分支 scope 一致）
- **索引**： [docs/issues/README.md](../../../docs/issues/README.md)
- **模板**： [issues-template.md](issues-template.md)

| scope | 文件 | 适用 |
|-------|------|------|
| `team` | `docs/issues/team.md` | 战队表 / 战队页 / Team API |
| `player` | `docs/issues/player.md` | 选手表 / 选手页 / Player API |
| `tournament` | `docs/issues/tournament.md` | 赛事（含 tournament_team） |
| `matches` | `docs/issues/matches.md` | 比赛及从表（match_stat 等） |
| `index` | `docs/issues/index.md` | 首页 `index.html`、首页区块 |
| `infra` | `docs/issues/infra.md` | 数据源、Filter/nginx、构建、`.cursor` 等非单表项 |

**新 scope**：复制 `issues-template.md` 为 `docs/issues/{scope}.md`，替换 `{模块中文名}`、`{scope}`，并在 `docs/issues/README.md` 登记一行。

### 创建时机（开发者）

| 场景 | 动作 |
|------|------|
| 首次为某模块记长期待办 | 若无对应 `{scope}.md`，按模板新建 |
| 竖切中发现「本期不做、以后做」 | 写入 `docs/issues/{scope}.md`，**不要**只留在进度文件 |
| 问题已修复 | 从「进行中」移到「已解决」，填提交 / 分支 |
| 合并 feature | **勿删** `docs/issues/*`；仅删 `docs/temp/*-module-progress.md` |

### 条目格式

- **ID**：`{SCOPE前缀}-{序号}`，如 `P-001`（player）、`I-001`（index）、`T-001`（team）
- **优先级**：`P0` 阻塞 → `P3` 优化想法
- **更新**：修改文件时刷新文首「更新」日期

### Agent 约定

- **不**在模块启动时自动创建 issues 文件（除非用户要求）。
- 用户说「记录到待办 / issues」→ 编辑对应 `docs/issues/{scope}.md`，**不**写入 Git 提交除非用户要求 commit。
- `/get_project_progress` 可**只读**扫描 `docs/issues/`，与进度文件分开汇报。

---

## 禁止

- **`on` 时**未指定层却一次性实现 F+B+R+T；**`on` 时**用户只说「开发某模块」却直接写 `entity` / `controller` / 整页前端
- **`off` 时**用户已点名单层却擅自跨层做完（除非用户同意继续）
- 跳过 `team` 直接做 `player_match_stat`（见 roadmap）
- 全项目「先做完所有前端」
- `Controller` 做页面路由
- 新 API 仿照 `AlphaController`（`/test/**`）
- 在 `feature/A` 上开发模块 B

---

## 检查清单（摘要）

见 [checklist.md](checklist.md)。

- **开 feature**：`feature/{表名}`、依赖数据、进度文件
- **开 fix**：`fix/{scope}-*`，无进度文件
- **合并 feature**：T 通过、删进度文件、squash → master
- **合并 update / fix**：自测、merge → master（update 用 checklist「合并前（update）」）
- **合并 chore**：独立 merge → master
