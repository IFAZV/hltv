# HLTV Git 工作流

> 模块竖切步骤（F/B/R/T）见 `.cursor/skills/hltv-module-dev/SKILL.md`。本文只规定**分支、提交、合并 master**。

## 原则

- **`master`** 是唯一长期分支，代表可运行、可部署的完整应用。
- **表名**用于 commit 的 `scope` 与 API 路径，**不再**用作长期 Git 分支名。
- 新工作与修旧模块均从 **最新 `master`** 拉**短生命周期**分支，合并后删除。

## 分支命名

| 类型 | 格式 | 示例 | 生命周期 |
|------|------|------|----------|
| 集成线 | `master` | — | 永久 |
| 新模块竖切 | `feature/{表名}` | `feature/player`、`feature/tournament` | 合并后删除 |
| 修已有模块 | `fix/{scope}-{简述}` | `fix/team-list-sort`、`fix/index-team-ranking` | 合并后删除 |
| 工具 / 配置 | `chore/{简述}` | `chore/project-test-cmd` | 合并后删除 |
| 仅文档 | `docs/{简述}` | `docs/git-workflow` | 合并后删除 |
| 快照备份 | `feature/backup/{说明}-{日期}` | 见 `docs/feature/` | **不**合并回 master |

### 新模块（`feature/{表名}`）

1. `git checkout master && git pull`
2. `git checkout -b feature/{表名}`
3. 按 skill 完成 F → B → R → T
4. 满足 [checklist](../.cursor/skills/hltv-module-dev/checklist.md)「合并前」后合入 `master`（见下）
5. 删除本地与远程 `feature/{表名}`

**例外**：阶段 5 从表（`match_stat`、`player_match_stat`）在 **`feature/matches`** 内收尾，不另开长期分支。

### 修改已完成模块（`fix/*`）

1. 从 `master` 拉 `fix/{scope}-{简述}`
2. 只改相关模块文件（或 `index` / `filter` 等 scope）
3. 合并回 `master` 后删除 `fix` 分支

### 已废弃

- 把 `team`、`player`、`tournament` 等表名当作**长期分支**持续开发。
- 向 `master`、`team`、`player` 等多个分支 **cherry-pick 同一修复**。

历史分支 `team` / `player` 已归档为 `archive/team`、`archive/player`（仅只读对照，勿再提交）。

---

## 提交信息（Conventional Commits）

```text
<type>(<scope>): <简述>

[可选正文]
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
| `team` / `player` / `tournament` / `matches` | 业务模块（与表名一致） |
| `index` | 首页 |
| `filter` | `NginxSimulationFilter` |
| `cursor` | `.cursor/*` |

示例：

- `feat(player): 选手模块竖切（F/B/R/T）`
- `fix(index): 修复首页战队排名一直显示加载中`

竖切过程中可在 `feature/*` 上多次提交；**合入 master 时建议 squash 为一条**（见下）。

---

## 合并 master

### 何时合并

- T 联调通过（`/project-test {模块}` 或手工验证 API + 页面）
- 已删除 `docs/temp/{表名}-module-progress.md`
- 未混入无关表业务

### 推荐：Squash Merge

```bash
git checkout master && git pull
git merge --squash feature/player
git commit -m "feat(player): 选手模块竖切（F/B/R/T）"
git push origin master
git branch -d feature/player
git push origin --delete feature/player   # 若曾推送
```

`master` 上每条 squash 提交对应一个可交付单元（一个模块或一次 fix）。

### fix 分支

- 从 `master` 拉出，合回 `master` 后删除。
- 通常仅 1 个 commit，可直接 merge 或 squash。

### 禁止

- 未 T 通过就合 `master`
- 在 `feature/A` 上开发模块 B
- 多分支 cherry-pick 同步同一修复

---

## 日常速查

| 目标 | 操作 |
|------|------|
| 新模块 `tournament` | `master` → `feature/tournament` → F/B/R/T → squash → `master` → 删分支 |
| 改 team | `master` → `fix/team-xxx` → `fix(team): …` → 合 `master` |
| 改首页 | `master` → `fix/index-xxx` → 合 `master` |
| 联调 | 合并前在 feature/fix 上验；合并后在 `master` 再验一次 |

---

## 里程碑标签（可选）

| 标签 | 含义 |
|------|------|
| `v0.1-team` | 战队模块基线 |
| `v0.2-player` | 选手模块合入 master 后 |

打 tag 在 `master` 上对应 squash 提交即可。
