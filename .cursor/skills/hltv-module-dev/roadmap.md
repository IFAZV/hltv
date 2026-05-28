# 阶段路线图与表依赖

## 数据库依赖（建表 / 插数顺序）

```
team → player / tournament → tournament_team → matches → match_stat → player_match_stat
```

## 项目阶段

只规定**做哪个模块**；模块内均走 [SKILL.md](SKILL.md) 的 F/B/R/T。

| 阶段 | 模块 | 分支 | 说明 |
|------|------|------|------|
| 0 | 基础设施 | — | 已就绪 |
| 1 | 战队 | `team` | **已基本完成** |
| 2 | 选手 | `player` | 依赖 `team` |
| 3 | 赛事 | `tournament` | |
| 4 | 比赛 | `matches` | 依赖 `team` + `tournament` |
| 5 | 比赛详情 | `matches` | 从表在同分支收尾，不另开分支 |
| 6 | 增强 | — | 统计、Header 统一、生产 nginx（可选） |

阶段 1 参考：`TeamController`（`/team/list`、`/team/{tid}`）。

## 分支名对照

| 模块 | 分支 |
|------|------|
| 战队 | `team` |
| 选手 | `player` |
| 赛事 | `tournament` |
| 赛事-队伍 | `tournament` 或 `tournament_team` |
| 比赛 | `matches` |
| 比赛详情从表 | 阶段 5 在 **`matches` 分支**收尾 |
