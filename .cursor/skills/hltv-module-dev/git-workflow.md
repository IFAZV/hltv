# HLTV Git 工作流

> 模块竖切（F/B/R/T）见 [SKILL.md](SKILL.md)。本文只规定**分支、提交、合并 master**。

## 原则

- **`master`** 是唯一长期分支，代表可运行、可部署的完整应用。
- **表名**用于 commit 的 `scope` 与 API 路径，**不再**用作长期 Git 分支名。
- 新工作与改旧模块均从 **最新 `master`** 拉**短生命周期**分支，合并后删除。

## 分支命名

| 类型 | 格式 | 示例 | 生命周期 |
|------|------|------|----------|
| 集成线 | `master` | — | 永久 |
| 新模块竖切（大交付） | `feature/{表名}` | `feature/tournament` | 合并后删除 |
| 修 bug（小交付） | `fix/{scope}-{简述}` | `fix/team-detail-points` | 合并后删除 |
| 增强旧模块（小交付） | `update/{scope}-{简述}` | `update/team-list-rating` | 合并后删除 |
| 工具 / 配置 | `chore/{简述}` | `chore/project-test-cmd` | 合并后删除 |
| 仅文档 | `docs/{简述}` | `docs/git-workflow` | 合并后删除 |
| 合并前快照（tag，优先） | `backup/pre-feat-{表名}-{YYYYMMDD}` | 大交付 squash 前 | 只读 |
| 合并前快照（分支，可选） | `feature/backup/master-before-feat-{表名}-{YYYYMMDD}` | 需长期对比时 | **不**合并回 master |

### 新模块（`feature/{表名}`）

1. `git checkout master && git pull`
2. `git checkout -b feature/{表名}`
3. 按 [SKILL.md](SKILL.md) 完成 F → B → R → T
4. 满足 [checklist.md](checklist.md)「合并前（feature）」后合入 `master`
5. 删除本地与远程 `feature/{表名}`

**例外**：阶段 5 从表在 **`feature/matches`** 内收尾。

### 修 bug（`fix/*`）

1. `git checkout master && git pull`
2. `git checkout -b fix/{scope}-{简述}`
3. 只改相关 scope；提交 **`fix(scope): …`**
4. 满足 [checklist.md](checklist.md)「合并前（fix / update）」后合入 `master`
5. 删除 `fix` 分支

### 增强旧模块（`update/*`）

用于已有模块的**增量能力**（新字段、新 UI、小 API 扩展），**不是**修错，也**不是**新表竖切。

1. `git checkout master && git pull`
2. `git checkout -b update/{scope}-{简述}`
3. 只改相关 scope；提交 **`feat(scope): …`**、`refactor(scope): …` 等（**不用** `fix` type）
4. 满足 checklist「合并前（fix / update）」后合入 `master`
5. 删除 `update` 分支

| 用 `fix/*` | 用 `update/*` |
|------------|----------------|
| 行为错了、崩了、和约定不符 | 在正确基础上加功能、改版、扩展 |
| commit：`fix(team): …` | commit：`feat(team): …` 等 |

**禁止**用 `feature/{表名}` 做旧模块小改（`feature` 仅新模块竖切或大交付）。

### 已废弃

- 表名作为长期分支（`team`、`player` 等）。
- 向 `master` 与多个临时分支重复 cherry-pick 同一修改。

---

## 提交信息（Conventional Commits）

```text
<type>(<scope>): <简述>
```

| type | 用途 |
|------|------|
| `feat` | 新能力（含 `update/*` 分支上的旧模块增强） |
| `fix` | 缺陷修复（**`fix/*` 分支**） |
| `refactor` | 无行为变化重构 |
| `docs` | 文档 |
| `chore` | 工具链、Cursor、依赖 |

| scope | 含义 |
|-------|------|
| `team` / `player` / `tournament` / `matches` | 业务模块 |
| `index` | 首页 |
| `filter` | `NginxSimulationFilter` |
| `cursor` | `.cursor/*` |

`feature/*` 可多次提交，合 master 时 **squash**。`fix/*`、`update/*` 通常单次或少量 commit 后 **merge**。

---

## 交付规模与合并前快照

| 规模 | 分支 | 合 master 前 backup tag |
|------|------|-------------------------|
| **大交付** | `feature/*` | **必须**：`backup/pre-feat-{表名}-{YYYYMMDD}` |
| **小交付** | `fix/*`、`update/*`、`chore/*`、`docs/*` | **不必** |

大交付 squash **之前**（示例）：

```bash
git checkout master && git pull
git tag -a backup/pre-feat-tournament-20260528 -m "squash 前的 master"
git push origin backup/pre-feat-tournament-20260528
```

---

## 合并 master

### 大交付（`feature/*`）

- T 联调通过；已删进度文件；未混无关表；**已打 backup tag**

```bash
git checkout master && git pull
git tag -a backup/pre-feat-tournament-20260528 -m "squash 前的 master"
git push origin backup/pre-feat-tournament-20260528
git merge --squash feature/tournament
git commit -m "feat(tournament): 赛事模块竖切（F/B/R/T）"
git push origin master
git branch -d feature/tournament
```

### 小交付（`fix/*` / `update/*`）

- 已自测；无进度文件；无 backup tag

```bash
git checkout master && git pull
git merge update/team-list-rating    # 或 fix/team-detail-points
git push origin master
git branch -d update/team-list-rating
```

### 禁止

- 未验证就合 `master`
- 在 `feature/A` 上开发模块 B
- 多分支 cherry-pick 同步同一修改

---

## 日常速查

| 目标 | 操作 |
|------|------|
| 新模块 | `feature/{表名}` → F/B/R/T → tag 备份 → squash → `master` |
| 修 team bug | `fix/team-xxx` → `fix(team): …` → merge |
| 增强 team | `update/team-xxx` → `feat(team): …` → merge |
| 改首页 bug | `fix/index-xxx` → merge |
| 改首页增强 | `update/index-xxx` → `feat(index): …` → merge |

---

## 里程碑标签（可选）

| 标签 | 含义 |
|------|------|
| `v0.1-team` | 战队模块基线 |
| `v0.2-player` | 选手模块已合入 master |
