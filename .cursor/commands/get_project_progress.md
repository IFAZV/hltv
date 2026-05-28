# Get Project Progress（项目进度）

读取 HLTV 项目整体或指定模块的竖切进度（F/B/R/T），汇总 roadmap、进度文件与代码现状，**不修改业务代码**。

## 用法

```
/get_project_progress
/get_project_progress team
/get_project_progress player
/get_project_progress tournament
/get_project_progress matches
```

命令后的第一个词为**模块名**（表名，小写）。未提供时输出**全项目**进度概览。

合法模块名：`team`、`player`、`tournament`、`matches`。

## 执行步骤

### 1. 读取基础资料（必做）

| 文件 | 用途 |
|------|------|
| `.cursor/skills/hltv-module-dev/roadmap.md` | 项目阶段、表依赖、各模块在 master 上的完成度 |
| `.cursor/skills/hltv-module-dev/learning-mode.md` | 当前 `learningMode`（`on` / `off`） |
| `.cursor/skills/hltv-module-dev/progress-template.md` | F/B/R/T 步骤名称对照 |

### 2. 解析模块参数

- 从用户本条消息中提取 `/get_project_progress` 之后的第一个 token 作为 `{module}`。
- 无 token 则 `{module}` 为空（全项目模式）。
- 若 token 不在合法模块名列表中，回复说明合法取值并**停止**（不猜测）。

### 3. 采集 Git 上下文（Shell）

在项目根目录执行：

```powershell
git branch --show-current
git tag -l "v*"
git branch -a | Select-String "feature/|update/|fix/"
```

用于判断：当前分支、已发布 tag（如 `v0.1-team`、`v0.2-player`）、进行中的 feature/update/fix 分支。

### 4. 扫描进度文件

- 列出 `docs/temp/*-module-progress.md`（Glob）。
- 路径规则：`docs/temp/{表名}-module-progress.md`。
- **已合入 master 的模块**通常已删除进度文件；此时以 roadmap + 代码扫描为准。

### 5. 代码现状探测（辅助，与进度文件交叉验证）

按模块快速检查（Glob / Grep，**只读**）：

| 模块 | Controller | 静态页 | Filter 路由 |
|------|------------|--------|-------------|
| `team` | `TeamController.java` | `team.html`、`team-detail.html` | `/team`、`/team/{id}` |
| `player` | `PlayerController.java` | `player.html`、`player-detail.html` | `/player`、`/player/{id}` |
| `tournament` | `TournamentController.java` | `tournament.html`（若有） | `/tournament` |
| `matches` | `MatchesController.java` | `match-detail.html`（若有） | `/matches/{id}` |

后端层：`entity`、`dao` + `mapper/*.xml`、`vo`、`service` 是否存在。

若进度文件与代码不一致，**以代码为准**，并在回复中注明「进度文件可能过期」。

---

## 输出：全项目模式（无 `{module}`）

必须包含以下区块（Markdown）：

### 标题与上下文

```markdown
## HLTV 项目进度

- 当前分支：`…`
- 开发模式：学习模式 `on` / 交付模式 `off`（来自 learning-mode.md）
- 相关 tag：`v0.1-team`、`v0.2-player`、…
- 进行中分支：（feature/update/fix 列表，无则写「无」）
```

### 阶段总览表

摘自 `roadmap.md`「项目阶段」表，列：**阶段** | **模块** | **状态** | **说明**

状态推断规则：

| 条件 | 状态 |
|------|------|
| roadmap 标注「已基本完成」/「已合入 master」且 Controller 存在 | ✅ 已完成 |
| 存在 `docs/temp/{表名}-module-progress.md` 或本地 `feature/{表名}` 分支 | 🚧 进行中 |
| roadmap 列为下一阶段、无进度文件、无 Controller | ⏳ 未开始 |

### 各模块竖切摘要

对每个已知模块一行摘要：**模块** | **F** | **B** | **R** | **T** | **备注**

- 有进度文件：按文件中 `[x]` / `[ ]` 汇总各层完成情况。
- 无进度文件且已合 master：四层均标 ✅（除非代码扫描发现明显缺口）。
- 未开始模块：四层均标 ⏳。

### 活跃进度文件

若 `docs/temp/` 下存在 `*-module-progress.md`，列出路径与最后更新日期（文件内「更新」字段）。

---

## 输出：单模块模式（有 `{module}`）

必须包含：

```markdown
## HLTV 模块进度：{module}

- 进度文件：`docs/temp/{module}-module-progress.md`（存在 / 不存在）
- 当前分支：…
- roadmap 说明：（摘自 roadmap 对应行）
```

### 竖切明细

若进度文件**存在**：原样汇总其「竖切进度」勾选列表（F1–F4、B1–B6、R、T），并附带「API 契约」「待解决问题」小节（有则摘录）。

若进度文件**不存在**：

1. 根据代码扫描逐项推断 F/B/R/T 完成度，用 ✅ / ⏳ / ❓ 标注。
2. 说明：「该模块可能已合入 master（进度文件已删）或尚未启动；以下为代码推断。」

### 建议下一步

根据未完成步骤与 `roadmap.md` 依赖，给出 **1～3 条**可执行的下一步（例如「开发 B3 dao+XML」「合并后删除进度文件」「启动 feature/tournament」）。**不要**在本命令中自动写代码或切分支。

---

## 输出格式示例（全项目）

```markdown
## HLTV 项目进度

- 当前分支：master
- 开发模式：交付模式 off
- 相关 tag：v0.1-team、v0.2-player
- 进行中分支：无

| 阶段 | 模块 | 状态 | 说明 |
|------|------|------|------|
| 1 | team | ✅ 已完成 | master，v0.1-team |
| 2 | player | ✅ 已完成 | 已合 master，v0.2-player |
| 3 | tournament | ⏳ 未开始 | feature/tournament |
| 4 | matches | ⏳ 未开始 | 依赖 team + tournament |

| 模块 | F | B | R | T | 备注 |
|------|---|---|---|---|------|
| team | ✅ | ✅ | ✅ | ✅ | 无进度文件 |
| player | ✅ | ✅ | ✅ | ✅ | 进度文件过期，以代码为准 |
| tournament | ⏳ | ⏳ | ⏳ | ⏳ | — |
| matches | ⏳ | ⏳ | ⏳ | ⏳ | — |

### 活跃进度文件

- `docs/temp/player-module-progress.md`（2026-05-27）— ⚠️ 与 master 代码不一致，建议更新或删除
```

## 注意

- 本命令**只读**；不创建分支、不写代码、不删进度文件（除非用户另下指令）。
- 进度文件是竖切进行中的工作记录；**合 master 后应删除**（见 `git-workflow.md`），故「无进度文件 ≠ 未开发」。
- 联调验证用 `/project-test {模块}`，与本命令互补。
- F/B/R/T 含义见 `.cursor/skills/hltv-module-dev/SKILL.md`。
