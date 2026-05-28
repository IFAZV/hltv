# 阶段路线图与表依赖

## 数据库依赖（建表 / 插数顺序）

```
team → player / tournament → tournament_team → matches → match_stat → player_match_stat
```

## 项目阶段

只规定**做哪个模块**；模块内均走 [SKILL.md](SKILL.md) 的 F/B/R/T。开发用**临时**分支 `feature/{表名}`，合入 **`master`** 后删除（见 [docs/git-workflow.md](../../../docs/git-workflow.md)）。

| 阶段 | 模块 | 开发分支（临时） | 说明 |
|------|------|------------------|------|
| 0 | 基础设施 | — | 已就绪 |
| 1 | 战队 | — | **已基本完成**（在 master） |
| 2 | 选手 | `feature/player` | 依赖 `team`；已合 master 可删分支 |
| 3 | 赛事 | `feature/tournament` | |
| 4 | 比赛 | `feature/matches` | 依赖 `team` + `tournament` |
| 5 | 比赛详情 | `feature/matches` | 从表在同分支收尾，不另开分支 |
| 6 | 增强 | `fix/*` / `chore/*` | 统计、Header 统一、生产 nginx（可选） |

阶段 1 参考：`TeamController`（`/team/list`、`/team/{tid}`）。

## 模块与 commit scope

| 模块 | scope（提交） | 开发分支示例 |
|------|---------------|--------------|
| 战队 | `team` | `fix/team-xxx`（增量） |
| 选手 | `player` | `feature/player` |
| 赛事 | `tournament` | `feature/tournament` |
| 赛事-队伍 | `tournament` | 与 `tournament` 同 `feature/tournament`，或 PR 说明范围 |
| 比赛 | `matches` | `feature/matches` |
| 比赛详情从表 | `matches` | 阶段 5 在 **`feature/matches`** 收尾 |
