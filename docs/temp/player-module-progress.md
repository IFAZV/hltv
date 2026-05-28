# 选手模块（feature/player）

| 项 | 内容 |
|---|---|
| 依赖 | `team` 表已有数据（`player.tid` 外键） |
| 更新 | 2026-05-28（+详情页与 `/{pid}` API） |

## 竖切进度

- [x] F1 页面 + `components.js`（`player.html` 已存在，导航已链 `/hltv/player`）
- [x] F2 API 路径与 `Result` / `data` 契约（见下）
- [x] F3 Mock + 加载/空/错态（`USE_MOCK`，`load()` 流程）
- [x] F4 `fetch` 真实 API（`USE_MOCK = false` → `/hltv/api/player/list`）
- [x] B1 种子脚本 `insert_player_data.sql`（需在库中执行）
- [x] B2 `entity`（`Player.java` 已存在，本分支无需新建）
- [x] B3 `dao` + XML（`selectAllPlayers` 返回 `Player`；战队信息在 Service 组装）
- [x] B4 `vo`：`PlayerVO`（列表）、`PlayerDetailVO`（详情）
- [x] B5 `service`：`PlayerService`（`getAllPlayers`、`getPlayerById`）
- [x] B6 `controller`：`PlayerController`（`/list`、`/{pid}`）
- [x] R Filter：`/hltv/player` → `player.html`；`/hltv/player/{数字}` → `player-detail.html`
- [x] F 详情页 `player-detail.html` + `fetch /api/player/{pid}`
- [ ] T 联调：执行种子 SQL、启服务验列表/详情 API 与友好 URL

## API 契约

### `GET /hltv/api/player/list`

| 字段 | 类型 | 说明 |
|------|------|------|
| `success` | boolean | |
| `msg` | string \| null | 失败时非空 |
| `data` | `PlayerVO[]` | |

**`PlayerVO`（列表项）**

| 字段 | 类型 | 说明 |
|------|------|------|
| `pid` | int | 主键 |
| `pname` | string | 选手昵称 |
| `country` | string | 国家/地区 |
| `photoUrl` | string | 头像 URL，可空 |
| `playerRating` | number | Rating |
| `tid` | int | 所属战队 ID |
| `tname` | string | 战队名称（JOIN `team`） |
| `logoUrl` | string | 战队 logo，可空 |
| `rank` | int | 按 `player_rating` 降序后的名次（Service 计算，同 `TeamVO.rank`） |

前端视图映射：`pname`→`nick`，`playerRating`→`rating`，`photoUrl`→`avatar`，`tname`→`team`。

### `GET /hltv/api/player/{pid}`

| 字段 | 类型 | 说明 |
|------|------|------|
| `success` | boolean | |
| `msg` | string \| null | 失败时非空（如「选手不存在」） |
| `data` | `PlayerDetailVO` | |

**`PlayerDetailVO`**：与列表项字段相同（`pid`、`pname`、`country`、`photoUrl`、`playerRating`、`tid`、`tname`、`logoUrl`、`rank`）。

## 已有代码（无需重做）

- `entity/Player.java`
- `dao/PlayerMapper.java` + `mapper/player-mapper.xml`（仅单条 CRUD，缺列表查询）
- `static/player.html`（Mock 数据 + 排序 UI）
- `js/components.js` 导航含「选手」

## 待解决问题

- [ ] `team` 种子队名与 Mock 中队名是否一致（如 `Team Vitality` vs `Vitality`），插入 `player` 前需对齐 `tid`
- [ ] 排名变化 `change`：库表无字段，列表页 v1 不展示或固定为 0
- [ ] `team.html` / `team-detail.html` 顶栏仍内联 HTML，与 `components.js` 重复（阶段 6 统一）

## 备注

- 竖切顺序：当前在 **F**；**R** 须在 **B6** 之后配置 Filter
- 合并本分支前删除本文件
