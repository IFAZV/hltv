# HLTV Rules 改进方案（临时文档）

> **已过时（2026-05-28 起勿作执行依据）**  
> Git / 分支策略以 [`.cursor/skills/hltv-module-dev/git-workflow.md`](../../.cursor/skills/hltv-module-dev/git-workflow.md) 为准；其中「分支名 = 表名」等表述**已废弃**。  
> 下文为历史审查记录，仅作对照。

> 生成说明：对 `.cursor/rules/hltv-project.mdc` 的审查结论与修订建议。  
> 本文档为临时参考，落地后可删除或归档。

## 状态标记使用说明

用标题前的前缀跟踪每条建议的处理结果。**未解决的不写任何标记**（无标记 = 待处理）。

| 标记 | 含义 | 何时打上 |
|------|------|----------|
| `[已解决]` | 已落实 | 已写入 `hltv-project.mdc` 和/或代码已按建议修改，验证通过 |
| `[已忽略]` | 刻意不做 | 评估后决定不改；须在条目下用一行 **忽略原因** 说明理由 |

### 书写格式

- 打在**章节标题**最前面（编号之后）：  
  `### [已解决] 2.1 主键命名 vs 阶段说明中的 {id}`  
  `### [已忽略] 4.4 规则篇幅与拆分`
- **不要**给未处理条目加 `[未解决]`、`[TODO]` 等标记。
- 同一父章节下可混合：部分子节有标记、部分无标记。
- 节内表格/列表若单独闭环，可在该行首加标记，格式：`| [已解决] | … |` 或列表项 `- [已忽略] …`。

### 忽略条目必填

```markdown
### [已忽略] x.x 标题

**忽略原因：** （一句话，例如：保持单文件 alwaysApply，暂不拆分）
```

### 进度（手动维护，可选）

| 已解决 | 已忽略 | 未解决（无标记条目数） |
|--------|--------|------------------------|
| 16 | 0 | — |

> 处理完一条就改标题前缀，并更新上表数字；全部 `[已解决]` 或 `[已忽略]` 后可归档/删除本文档。

---

## 一、审查结论摘要

当前 rules **整体可用**：前后端分离、`/api` 与页面路径分离、表名分支、跨模块依赖顺序、模块内「前端 Mock → 后端自下而上」与 `TeamController` / `NginxSimulationFilter` 基本一致。

主要问题集中在：**规则内部用词不一致**、**一分支一表与阶段 5 冲突**、**关联表未定义例外**、**与代码现状（Filter、Result、Thymeleaf）脱节**。

---

## 二、规则内部矛盾 / 不一致

### [已解决] 2.1 主键命名 vs 阶段说明中的 `{id}`

| 位置 | 现状 | 问题 |
|------|------|------|
| 「后端数据接口路径命名」 | 要求 `tid`、`pid`、`matchId` 等 | 正确 |
| 阶段 2.2 | 写 `/player/{id}` | 与「不用笼统 id」冲突 |
| 阶段 4.3 | 写 `/match/{id}` | 表名为 `matches`，应为 `matchId` |
| API 命名表第 60 行 | URL 列写 `{id}` | 与同节主键规范冲突 |

**建议改写：**

- 页面模拟路由：`/hltv/player/{数字}` → `player-detail.html`（pathname 解析 id，表述用「数字」即可）
- 数据接口：`/hltv/api/player/{pid}`、`/hltv/api/matches/{matchId}`
- 表格「对外完整 URL」列统一为主键名，勿写 `{id}`

### [已解决] 2.2 「一表一分支」vs 阶段 5

- Git 规则：分支名 = 表名，**不在同一分支混做无关表**
- 阶段 5：同时涉及 `match_stat` + `player_match_stat`

**已采用方案 2：** 阶段 5 在 **`matches` 分支**收尾，先完成 `matches` 竖切；`match_stat` 与 `player_match_stat` 可在同一 PR 内完成。已写入 `hltv-project.mdc`（Git 操作约定 + 阶段 5 标题）。

### [已解决] 2.3 `tournament_team` 与单表 Controller 规范

关联表不适合强行「一表一 `XxxController` + `/tournament_team`」。

**建议增加「关联表例外」：**

- 优先作为子资源：`GET /tournament/{tournamentId}/teams`、`GET /team/{tid}/tournaments`
- 若独立 Mapper：可放在 `TournamentController` / `TeamController`，不强制 `TournamentTeamController`
- 分支：可与 `tournament` 同分支，或单独 `tournament_team` 但须在 rules 中写明

### [已解决] 2.4 阶段 1.2 漏写 entity

「后端自下而上」为：`entity → dao → vo → service → controller`  
阶段 1.2 写为：`种子数据 → Mapper → VO → …`，**缺少 entity**。

**建议：** 阶段 1.2 改为  
`种子数据 → entity → Mapper → VO → Service → Controller`

### [已解决] 2.5 「前端登记模拟路由」表述

职责表写「前端在 Filter 中登记路由」，但 `NginxSimulationFilter` 是 **Java 后端组件**。

**处理结论（不采纳「改归后端职责」）：** 继续强调**严格前后端分离**——页面路由归属前端；Filter **仅模拟**生产 nginx 的前端路由与 `/api` 转发，不改变架构分工。已在 `hltv-project.mdc` 中明确「模拟」含义及本地 Filter / 生产 nginx 对照，前端新增页面时同步维护 Filter 映射与 `components.js`。

---

## 三、规则与项目现状不符

| 项 | Rules 说法 | 代码现状 | 建议 |
|----|------------|----------|------|
| [已解决] Thymeleaf | 禁止业务 Thymeleaf 页 | `pom.xml` 仍依赖 thymeleaf，未使用 | 已写入技术栈：业务页仅用 static HTML，依赖可保留 |
| [已解决] 战队模块开发顺序 | 阶段 1 强调前端先行 | Team 后端已存在 | 阶段 1 标明「已基本完成」；自 player 起严格 F→B |
| [已解决] `/hltv/player` | 示例新增模块路由 | Filter **未**配置，`components.js` 已链 `/hltv/player` | 选手模块未开发完，Filter 阶段 2 再配；rules 已说明 |
| [已忽略] Header 统一 | 阶段 6 可选 | `team.html` 等仍为内联 header | 阶段 6 体验优化，不阻塞；见下方说明 |
| [已解决] `Result` 契约 | F2 侧重 `data` | 实际为 `success` + `msg` + `data` | 已增「Result 响应契约」与 F2 更新 |
| [已解决] 前端错误处理 | 未写 | 仅 `result.data`，未判断 `success`/`msg` | 已写入联调规范与示例代码 |
| [已解决] `AlphaController` | 勿仿照 | `/test/team` 仍存在 | 已注明历史测试接口，新功能禁止仿照 |

---

## 四、技术细节建议补入 rules

### [已解决] 4.1 模拟路由注册时机（原改进稿亦含 Spring `/list` 顺序）

**采用方案：** 友好 URL 在**前端编写阶段**规划；**`NginxSimulationFilter` 在 `Controller` 编写完成（B6）之后**再注册。已写入「模拟路由」「单模块开发顺序」§3 及阶段表「路由」行。

另：Spring `GET /list` 须先于 `GET /{主键}` 声明，已补入 API「HTTP 与方法」。

### [已解决] 4.2 「前端先行」与数据库

**采用方案：** **前端编写阶段**（F1–F4）仅用 Mock，**不依赖数据库**；种子数据仍在后端 B1，联调前就绪。已写入「前端先行（前端编写阶段）」。

### [已解决] 4.3 分层表述易混淆

**采用方案：** 在「单模块开发顺序」增加「分层勿混读」表：运行时 `controller→service→dao` vs 实现 `entity→…→controller`。技术栈行保留简注。

### [已解决] 4.4 规则篇幅与拆分

**已拆分：**

| 文件 | `alwaysApply` | 内容 |
|------|---------------|------|
| `hltv-core.mdc` | `true` | 技术栈、架构与接口、代码规范 |
| `hltv-workflow.mdc` | `true` | 开发流程、Git、阶段路线图、附录检查清单 |
| `hltv-project.mdc` | `false` | 仅索引，指向上述两文件，避免重复维护 |

原 `hltv-project.mdc` 正文已迁移，请勿再在索引文件中堆叠规范。

---

## 五、建议保留（无需大改）

- 严格前后端分离：`/hltv/api/**` vs 页面路径
- 资源前缀 = 表名（小写）：`/team`、`/matches`
- 列表 `GET /list`、详情 `GET /{主键字段名}`
- 跨模块：数据库外键顺序
- 模块内：前端 Mock 定契约 → 后端自下而上
- `TeamController` 作为参考模板

---

## 六、修订优先级与具体改法

### 高优先级

1. **统一路径用语**  
   - 阶段 2.2：`/player/{id}` → 页面 `/hltv/player/\d+`，API `/hltv/api/player/{pid}`  
   - 阶段 4.3：`/match/{id}` → 页面 `/hltv/matches/\d+`（或 `match-detail.html`），API `/hltv/api/matches/{matchId}`  
   - API 表第 60 行 `{id}` → `{主键字段名}`

2. **模拟路由与导航一致**  
   - 新增：每增加友好 URL，必须同时改 `NginxSimulationFilter` + `components.js`（及相关页内链）

3. **`Result` 与前端**  
   ```markdown
   - 响应体：`success`（boolean）、`msg`（String）、`data`（T）
   - 成功：`success === true`，`data` 有值
   - 失败：`success === false`，`msg` 非空，`data` 一般为 null
   - 前端：先判断 `success` 或 `msg`，再渲染 `data`
   ```

### 中优先级

4. **分支策略例外**  
   - `tournament_team`：子资源 or 跟 `tournament` 分支  
   - 阶段 5：拆分支或写明依附 `matches` 分支

5. **已有 team 模块**  
   ```markdown
   阶段 1 战队模块后端已存在；后续仅在同一分支做增量（前端子模块、VO 扩展）。
   新模块（player 起）严格按「前端 → 后端」执行。
   ```

6. **Filter 职责归属**  
   - 从「前端职责」移到「模拟路由 / 基础设施」

### 低优先级

7. 阶段 1.2 补上 `entity`  
8. API 节补充 `/list` 须在 `/{pk}` 之前声明  
9. Thymeleaf：注明依赖存在但不用于业务页  
10. 考虑 rules 拆分为 core + workflow  

---

## 七、建议新增的 rules 片段（草稿，可直接粘贴改编）

### 7.1 关联表例外

```markdown
### 关联表（如 tournament_team）

- 不强制独立的 `@RequestMapping("/tournament_team")` Controller
- 优先：`GET /tournament/{tournamentId}/teams` 或 `GET /team/{tid}/tournaments`
- 分支：与主表 `tournament` 同分支，或单独 `tournament_team` 时须在 PR 说明范围
```

### 7.2 Result 与前端联调

```markdown
### Result 响应（与 TeamController 一致）

| 字段 | 说明 |
|------|------|
| success | true 成功，false 失败 |
| msg | 失败时为错误文案；成功常为 null |
| data | 业务数据 VO / List |

前端 fetch 后须判断 `success`（或 `msg`），不可只读 `data`。
```

### 7.3 模拟路由检查清单

```markdown
新增页面时同步：

1. `static/xxx.html`
2. `NginxSimulationFilter` 增加 `/xxx`、`/xxx/\d+` 等规则
3. `components.js` NAV_ITEMS href 与 Filter 一致
4. 页面内 `fetch` 使用 `/hltv/api/...`，不用页面路径当 API
```

### 7.4 已有模块说明

```markdown
战队（team）模块 Controller/Service 已上线；阶段 1 以补前端子模块与联调为主。
自选手（player）起的新模块，严格执行「前端 Mock → 后端自下而上」。
```

---

## 八、落地步骤建议

1. 按「六、修订优先级」修改 `hltv-project.mdc`  
2. 本地对照 `TeamController`、`NginxSimulationFilter`、各 HTML 的 `fetch` 扫一遍  
3. （可选）补 Filter：`/player` → `player.html`  
4. （可选）前端统一 `success`/`msg` 错误处理  
5. 确认无误后删除或归档本文档 `docs/temp/rules-improvement-plan.md`  

---

## 九、变更记录

| 日期 | 说明 |
|------|------|
| 2026-05-27 | 初稿：基于 rules 审查对话整理 |
| 2026-05-27 | 增加「状态标记使用说明」：`[已解决]` / `[已忽略]`，未解决不写标记 |
| 2026-05-27 | 2.1–2.4 已落地至 `hltv-project.mdc`（2.2 采用 matches 分支收尾方案） |
| 2026-05-27 | 2.5：强调前后端分离 + Filter 仅模拟前端路由（不改架构归属） |
| 2026-05-27 | 第三节 7 项已落地至 `hltv-project.mdc` |
| 2026-05-27 | 4.1–4.3 已落地（Filter 在 Controller 后注册；前端阶段 Mock 不依赖库；分层对照表） |
| 2026-05-27 | 4.4 rules 拆分为 `hltv-core.mdc` + `hltv-workflow.mdc` |

### 补充说明：「Header 统一」是什么（表内倒数第 4 项）

`components.js` 提供 `HLTV.renderHeader()` / `renderFooter()`，用于统一顶栏导航。**`index.html`、`player.html`** 已调用；**`team.html`、`team-detail.html`** 仍在各自 HTML 里**复制粘贴**了一段 `<header>`，与 `components.js` 重复。

- **不是 bug**：各页都能用，只是改导航要改多处。  
- **为何写在阶段 6**：属于 UI 一致性/维护性优化，不影响 API 与业务竖切。  
- **若要处理**：把 team 页改为 `<header id="site-header"></header>` + `HLTV.renderHeader('team')`，与首页一致。
