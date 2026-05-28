# HLTV Git 工作流

> 模块竖切（F/B/R/T）见 [SKILL.md](SKILL.md)。本文只规定**分支、提交、合并 master**。

## 原则

- **`master`** 是唯一长期分支，代表可运行、可部署的完整应用。
- **表名**用于 commit 的 `scope` 与 API 路径，**不再**用作长期 Git 分支名。
- 新工作与修旧模块均从 **最新 `master`** 拉**短生命周期**分支，合并后删除。

## 混合范围（放宽）

允许在**同一临时分支**内做**小范围、同一交付**的混合，降低「一分支一 scope」的刚性要求：

| 允许 | 示例 |
|------|------|
| 主业务 + 少量配套 | `update/team-roster` 上 `feat(team)` + `chore(cursor)` / `docs(cursor)`（规则、project-test 等同次改动） |
| 同 scope 多 commit | `feat(team)` 与 `docs(cursor)` 分条提交，合并时 **merge** 进 `master` |
| 必要共享文件 | 增强 team 时改动 `PlayerMapper`（队员列表）等**直接依赖** |

仍**禁止**的混合：

| 禁止 | 示例 |
|------|------|
| **跨业务表** | 在 `update/team-*` 上做 `player` 列表新功能 |
| **两套独立交付** | 同一分支既做 team 队员又做 tournament 竖切 |
| **chore 分支夹大块业务** | `chore/*` 上改 Controller / 页面 |
| **未自测合 master** | 见下节「何时合并」 |

独立 `chore/*` 仍推荐用于**纯**工具链/规范整理；与业务同分支合并时，以**主分支类型**（`update` / `fix` / `feature`）选 checklist 合并前条目。

## 分支命名

| 类型 | 格式 | 示例 | 生命周期 |
|------|------|------|----------|
| 集成线 | `master` | — | 永久 |
| 新模块竖切 | `feature/{表名}` | `feature/tournament` | 合并后删除 |
| 增强旧模块 | `update/{scope}-{简述}` | `update/team-roster` | 合并后删除 |
| 修 bug | `fix/{scope}-{简述}` | `fix/team-detail-points`、`fix/index-team-ranking` | 合并后删除 |
| 工具 / 配置 | `chore/{简述}` | `chore/learning-mode` | 合并后删除 |
| 仅文档 | `docs/{简述}` | `docs/git-workflow` | 合并后删除 |
| 快照备份 | `feature/backup/{说明}-{日期}` | 见 `docs/feature/` | **不**合并回 master |

### 新模块（`feature/{表名}`）

1. `git checkout master && git pull`
2. `git checkout -b feature/{表名}`
3. 按 [SKILL.md](SKILL.md) 完成 F → B → R → T
4. 满足 [checklist.md](checklist.md)「合并前（feature）」后合入 `master`
5. 删除本地与远程 `feature/{表名}`

**例外**：阶段 5 从表（`match_stat`、`player_match_stat`）在 **`feature/matches`** 内收尾。

### 增强旧模块（`update/*`）

在 **master 上已有** 的模块上增加能力（新 API、新页面区块等），**不是**修缺陷。

1. `git checkout master && git pull`
2. `git checkout -b update/{scope}-{简述}`
3. 只改该 scope（及必要共享文件）；提交 **`feat(scope): …`** 或 `refactor(scope): …`（**不用** `fix` type）
4. 满足 [checklist.md](checklist.md)「合并前（update）」后合入 `master`
5. 删除本地与远程 `update/...` 分支

同分支可含少量 `chore(cursor)` / `docs(cursor)`（见上节「混合范围」）；大块、无关规范建议仍走独立 `chore/*`。

### 修 bug（`fix/*`）

1. `git checkout master && git pull`
2. `git checkout -b fix/{scope}-{简述}`
3. 只改相关 scope 文件；提交 **`fix(scope): …`**
4. 满足 [checklist.md](checklist.md)「合并前（fix）」后合入 `master`
5. 删除 `fix` 分支

### 工具 / 配置（`chore/*`）

1. `git checkout master && git pull`
2. `git checkout -b chore/{简述}`
3. 只改 `.cursor/*`、构建脚本等；提交 `chore(cursor): …` 等
4. 自测（若影响 Agent 流程）后 **merge** 入 `master`
5. 删除 `chore` 分支

### 已废弃

- 把 `team`、`player` 等表名当作**长期分支**持续开发。
- 向 **`master` 与多个临时分支**重复 cherry-pick 同一修复（历史 `team`/`player` 已归档为 `archive/*`，只读）。

---

## 提交信息（Conventional Commits）

```text
<type>(<scope>): <简述>
```

| type | 用途 |
|------|------|
| `feat` | 新模块、新 API、新页面 |
| `fix` | 缺陷修复 |
| `refactor` | 无行为变化重构 |
| `docs` | 文档 |
| `chore` | 工具链、Cursor、依赖 |

| scope | 含义 |
|-------|------|
| `team` / `player` / `tournament` / `matches` | 业务模块 |
| `index` | 首页 |
| `filter` | `NginxSimulationFilter` |
| `cursor` | `.cursor/*` |

`feature/*` 上可多次提交；合入 `master` 时建议 **squash 为一条**（见下）。`update/*` 可多次提交；合入时 **merge**（或 squash 为一条，团队自选）。`fix/*`、`chore/*` 通常单次提交。

---

## 合并 master

### 合并说明（必须写清更新内容）

合入 `master` 时，除执行 `git merge` / `squash` 外，**必须**让人一眼看懂「改了什么」：

| 方式 | 要求 |
|------|------|
| **merge commit**（`update/*`、`fix/*` 默认） | 使用 `--no-ff` 并写 **标题 + 正文**（见下示例）；禁止仅用 `Merge branch 'xxx'` 空泛一句 |
| **squash**（`feature/*` 或自选） | 一条 `feat/fix(scope): 简述`，正文用列表列出 F/B/R/T 或主要文件 |
| **Agent / 对话** | 合并前用 `git log master..分支 --oneline` 汇总；合并后在回复中贴 **「本次合入 master 的更新」** 表格或列表 |
| **Gitee PR**（若使用） | PR 描述含：业务改动、API/页面、配套 chore/docs、自测结论 |

**`update/*` merge 示例：**

```bash
git checkout master && git pull
git merge --no-ff update/team-roster \
  -m "merge(update/team-roster): 战队详情队员阵容" \
  -m "业务: GET /team/{tid}/players; team-detail 队员卡片按昵称排序" \
  -m "配套: 学习模式开关、回复状态头、git-workflow 混合范围放宽"
git push origin master
```

**`feature/*` squash 示例：**

```bash
git merge --squash feature/tournament
git commit -m "feat(tournament): 赛事模块竖切（F/B/R/T）" -m "- F: tournament.html + Mock
- B: entity/dao/service/controller
- R: /hltv/tournament 友好 URL
- T: /project-test tournament 通过"
```

### 何时合并（`feature/*`）

- T 联调通过（`/project-test {模块}` 或手工验证）
- 已删除 `docs/temp/{表名}-module-progress.md`
- 未混入无关表业务

**推荐 squash：**

```bash
git checkout master && git pull
git merge --squash feature/tournament
git commit -m "feat(tournament): 赛事模块竖切（F/B/R/T）"
git push origin master
git branch -d feature/tournament
git push origin --delete feature/tournament   # 若曾推送
```

### 何时合并（`update/*`）

- 相关页面 / API 已自测（`/project-test {scope}`）
- **不需要**进度文件（可选 `docs/temp` 备注，合并前可删）
- 未混入**跨表**无关业务（小范围 `chore`/`docs` 配套允许，见「混合范围」）

**推荐 merge（含说明，见上节）：**

```bash
git checkout master && git pull
git merge --no-ff update/team-roster -m "merge(update/team-roster): …" -m "业务: …" -m "配套: …"
git push origin master
git branch -d update/team-roster
git push origin --delete update/team-roster   # 若曾推送
```

### 何时合并（`fix/*`）

- 相关页面 / API 已自测（`/project-test {scope}`）
- **不需要**进度文件
- 未混入无关模块

**推荐**（单 commit 时直接 merge）：

```bash
git checkout master && git pull
git merge fix/team-detail-points
git push origin master
git branch -d fix/team-detail-points
```

### 何时合并（`chore/*`）

- 改动已自检（规则/skill 可读、无冲突）
- **未**混入业务模块代码

```bash
git checkout master && git pull
git merge chore/learning-mode
git push origin master
git branch -d chore/learning-mode
```

### 禁止

- 未验证就合 `master`
- 在 `feature/A` 上开发模块 B
- **跨业务表**混在同一分支；`chore/*` 夹带整块新模块业务
- 多分支 cherry-pick 同步同一修复

---

## 日常速查

| 目标 | 操作 |
|------|------|
| 新模块 | `master` → `feature/{表名}` → F/B/R/T → squash → `master` |
| 增强 team | `master` → `update/team-xxx` → `feat(team): …` → merge → `master` |
| 修 team bug | `master` → `fix/team-xxx` → `fix(team): …` → merge → `master` |
| 改 Cursor 规范 | `master` → `chore/xxx` → merge → `master` |
| 改首页 | `master` → `fix/index-xxx` → merge → `master` |

---

## 里程碑标签（可选）

| 标签 | 含义 |
|------|------|
| `v0.1-team` | 战队模块基线 |
| `v0.2-player` | 选手模块已合入 master |
