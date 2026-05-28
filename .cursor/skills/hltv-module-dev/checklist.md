# 模块开发检查清单

## 开新模块（`feature/{表名}`）

- [ ] 已从 `master` 拉取最新并创建 `feature/{表名}`（见 [git-workflow.md](git-workflow.md)）
- [ ] 依赖表已有数据（见 [roadmap.md](roadmap.md)）
- [ ] 已创建 `docs/temp/{表名}-module-progress.md`（见 [progress-template.md](progress-template.md)）

## 开修复（`fix/{scope}-*`）

- [ ] 已从 `master` 拉取最新并创建 `fix/{scope}-{简述}`
- [ ] 改动范围仅限该 scope（及必要共享文件）
- [ ] 计划使用 commit type **`fix`**

## 开增强（`update/{scope}-*`）

- [ ] 已从 `master` 拉取最新并创建 `update/{scope}-{简述}`
- [ ] 改动为增量能力（非修 bug、非新表竖切）
- [ ] 计划使用 commit type **`feat`** / **`refactor`**（**非** `fix`）

## 竖切中（仅 `feature/*`）

- [ ] F：Mock 完成；**未**改 `NginxSimulationFilter`
- [ ] B：按 entity → dao → vo → service → controller，无跳层
- [ ] R：`Controller` 完成后再配 Filter / nginx
- [ ] T：Mock → 真实 API；`success` / `msg` / `data` 与页面路由已验

## 合并前（feature · 大交付）

- [ ] 本分支未混入无关表的业务
- [ ] 已删除 `docs/temp/{表名}-module-progress.md`
- [ ] API 符合 `.cursor/rules/hltv-core.mdc` §2.4、§2.5
- [ ] T 联调已通过
- [ ] 已在 squash **之前** 打 tag `backup/pre-feat-{表名}-{YYYYMMDD}` 并推送
- [ ] 已 **squash** 合入 `master` 并推送
- [ ] 已删除本地 / 远程 `feature/{表名}`

## 合并前（fix / update · 小交付）

- [ ] **未**要求合并前 backup tag
- [ ] 改动已自测（页面 + API）
- [ ] 提交类型与分支一致：`fix/*` → `fix(scope):`；`update/*` → `feat(scope):` 等
- [ ] 已合入 `master` 并推送
- [ ] 已删除本地 / 远程 `fix/...` 或 `update/...` 分支
- [ ] **未**使用进度文件

## 禁止（再次强调）

- 跳过 `team` 做 `player_match_stat`
- 全项目「先所有前端」
- Controller 做页面路由
- 新 API 仿照 `AlphaController`
- 表名作为长期分支；多分支 cherry-pick
- 旧模块小改用 `feature/{表名}`（应用 `update/*`）
