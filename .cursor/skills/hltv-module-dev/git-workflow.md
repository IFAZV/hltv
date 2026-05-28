# HLTV Git 工作流

> 模块竖切（F/B/R/T）见 [SKILL.md](SKILL.md)。本文只规定**分支、提交、合并 master**。

## 原则

- **`master`** 是唯一长期分支，代表可运行、可部署的完整应用。
- **表名**用于 commit 的 `scope` 与 API 路径，**不再**用作长期 Git 分支名。
- 新工作与修旧模块均从 **最新 `master`** 拉**短生命周期**分支，合并后删除。

## 分支命名

| 类型 | 格式 | 示例 | 生命周期 |
|------|------|------|----------|
| 集成线 | `master` | — | 永久 |
| 新模块竖切 | `feature/{表名}` | `feature/tournament` | 合并后删除 |
| 修已有模块 | `fix/{scope}-{简述}` | `fix/team-list-sort`、`fix/index-team-ranking` | 合并后删除 |
| 工具 / 配置 | `chore/{简述}` | `chore/project-test-cmd` | 合并后删除 |
| 仅文档 | `docs/{简述}` | `docs/git-workflow` | 合并后删除 |
| 快照备份 | `feature/backup/{说明}-{日期}` | 见 `docs/feature/` | **不**合并回 master |

### 新模块（`feature/{表名}`）

1. `git checkout master && git pull`
2. `git checkout -b feature/{表名}`
3. 按 [SKILL.md](SKILL.md) 完成 F → B → R → T
4. 满足 [checklist.md](checklist.md)「合并前（feature）」后合入 `master`
5. 删除本地与远程 `feature/{表名}`

**例外**：阶段 5 从表（`match_stat`、`player_match_stat`）在 **`feature/matches`** 内收尾。

### 修改已完成模块（`fix/*`）

1. `git checkout master && git pull`
2. `git checkout -b fix/{scope}-{简述}`
3. 只改相关 scope 文件；提交 `fix(scope): …`
4. 满足 [checklist.md](checklist.md)「合并前（fix）」后合入 `master`
5. 删除 `fix` 分支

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

`feature/*` 上可多次提交；合入 `master` 时建议 **squash 为一条**（见下）。`fix/*` 通常单次提交。

---

## 合并 master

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

### 何时合并（`fix/*`）

- 相关页面 / API 已自测（可用 `/project-test {scope}`）
- **不需要**进度文件
- 未混入无关模块

**推荐**（单 commit 时直接 merge）：

```bash
git checkout master && git pull
git merge fix/team-detail-points
git push origin master
git branch -d fix/team-detail-points
```

### 禁止

- 未验证就合 `master`
- 在 `feature/A` 上开发模块 B
- 多分支 cherry-pick 同步同一修复

---

## 日常速查

| 目标 | 操作 |
|------|------|
| 新模块 | `master` → `feature/{表名}` → F/B/R/T → squash → `master` |
| 修 team | `master` → `fix/team-xxx` → `fix(team): …` → merge → `master` |
| 改首页 | `master` → `fix/index-xxx` → merge → `master` |

---

## 里程碑标签（可选）

| 标签 | 含义 |
|------|------|
| `v0.1-team` | 战队模块基线 |
| `v0.2-player` | 选手模块已合入 master |
