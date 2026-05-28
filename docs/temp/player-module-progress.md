# 选手（feature/player）

| 项 | 内容 |
|---|---|
| 依赖 | `team` 种子数据（`insert_team_data.sql`） |
| 更新 | 2026-05-28 |
| 基线 | `master` 已含首版竖切（`cba9b1d` / tag `v0.2-player`） |

## 竖切进度（首版 · 已在 master）

- [x] F1 页面 + `components.js`
- [x] F2 API 路径与 `Result` / `data` 契约
- [x] F3 Mock + 加载/空/错态
- [x] F4 `fetch` 与渲染
- [x] B1 种子数据（`insert_player_data.sql`）
- [x] B2 `entity`
- [x] B3 `dao` + XML
- [x] B4 `vo`
- [x] B5 `service`
- [x] B6 `controller`
- [x] R Filter / nginx 友好 URL
- [x] T 联调（已合入 master）

## 本分支待办（增量）

- [ ] （在此填写下一项功能，再按 F/B/R/T 勾选）

## API 契约（master 基线）

| 接口 | 说明 |
|------|------|
| `GET /hltv/api/player/list` | `data`: `List<PlayerVO>`，含排名 |
| `GET /hltv/api/player/{pid}` | `data`: `PlayerDetailVO`；不存在时 `success=false` |

## 待解决问题

## 备注

- 勿 checkout 只读分支 `archive/player`；开发在 `feature/player`，合入后删除。
- `player_match_stat` 属阶段 5，在 `feature/matches` 收尾，不在本分支。
