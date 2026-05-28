# 模块待解决问题（开发者手动维护）

各模块已知问题、技术债与未排期需求，按 **scope** 分文件存放。

| scope | 文件 | 说明 |
|-------|------|------|
| `team` | [team.md](team.md) | 战队模块 |
| `player` | [player.md](player.md) | 选手模块 |
| `index` | [index.md](index.md) | 首页（`index.html` 等） |
| `tournament` | [tournament.md](tournament.md) | 赛事模块 |
| `matches` | [matches.md](matches.md) | 比赛模块 |
| `infra` | [infra.md](infra.md) | 基础设施 / 工具链（可选） |

**创建与维护标准**见 `.cursor/skills/hltv-module-dev/SKILL.md`「待解决问题文档」及 [issues-template.md](../../.cursor/skills/hltv-module-dev/issues-template.md)。

与 `docs/temp/*-module-progress.md` 的区别：进度文件随 **feature 竖切** 临时存在，合 master 后删除；本目录文件**长期保留**。
