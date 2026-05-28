# 模块开发检查清单

## 开新模块

- [ ] 分支名 = 表名（小写）
- [ ] 依赖表已有数据（见 [roadmap.md](roadmap.md)）
- [ ] 已创建 `docs/temp/{表名}-module-progress.md`（见 [progress-template.md](progress-template.md)）

## 竖切中

- [ ] F：Mock 完成；**未**改 `NginxSimulationFilter`
- [ ] B：按 entity → dao → vo → service → controller，无跳层
- [ ] R：`Controller` 完成后再配 Filter / nginx
- [ ] T：Mock → 真实 API；`success` / `msg` / `data` 与页面路由已验

## 合并前

- [ ] 本分支未混入无关表的业务
- [ ] 已删除 `docs/temp/{表名}-module-progress.md`
- [ ] API 符合 `.cursor/rules/hltv-core.mdc` §2.4、§2.5

## 禁止（再次强调）

- 跳过 `team` 做 `player_match_stat`
- 全项目「先所有前端」
- Controller 做页面路由
- 新 API 仿照 `AlphaController`
