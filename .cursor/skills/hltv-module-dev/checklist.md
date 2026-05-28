# 模块开发检查清单

## 开发模式（每次对话）

- [ ] 已 Read [learning-mode.md](learning-mode.md)，回复开头为：`[学习模式] 开启|关闭` → **空行** → `[Skill] …`（非 `on`/`off`）
- [ ] **`on`**：用户仅说「开发某模块」→ 只准备，无业务代码；指定层 → 只做该层后停止
- [ ] **`off`**：用户说「开发某模块」→ 按序完成 F→B→R→T（未完成的步）
- [ ] 用户说「开启/关闭学习模式」→ 已更新 `learning-mode.md` 中的 `learningMode`
- [ ] 进度文件中仅勾选**本回合实际完成**的项

## 开新模块（`feature/{表名}`）

- [ ] 已从 `master` 拉取最新并创建 `feature/{表名}`（见 [git-workflow.md](git-workflow.md)）
- [ ] 依赖表已有数据（见 [roadmap.md](roadmap.md)）
- [ ] 已创建 `docs/temp/{表名}-module-progress.md`（见 [progress-template.md](progress-template.md)）
- [ ] 若有跨分支待办：已记入或确认存在 `docs/issues/{表名}.md`（见 [issues-template.md](issues-template.md)）

## 开增强（`update/{scope}-*`）

- [ ] 已从 `master` 拉取最新并创建 `update/{scope}-{简述}`
- [ ] 改动范围仅限该 scope（及必要共享文件、见 git-workflow「混合范围」）
- [ ] 若含 `chore`/`docs`：仅为同次交付配套，**未**夹带其它业务表改动

## 开修复（`fix/{scope}-*`）

- [ ] 已从 `master` 拉取最新并创建 `fix/{scope}-{简述}`
- [ ] 改动范围仅限该 scope（及必要共享文件）

## 竖切中（`feature/*` / `update/*`，按用户指定的层验收）

- [ ] F（若本回合做 F）：Mock 完成；**未**改 `NginxSimulationFilter`
- [ ] B（若本回合做 B）：仅已点名的 B1…B6；无跳层、未顺带做 F/R/T
- [ ] R（若本回合做 R）：`Controller` 已完成后再配 Filter / nginx
- [ ] T（若本回合做 T）：Mock → 真实 API；`success` / `msg` / `data` 与页面路由已验

## 合并前（feature）

- [ ] 本分支未混入无关表的业务
- [ ] 已删除 `docs/temp/{表名}-module-progress.md`
- [ ] API 符合 `.cursor/rules/hltv-core.mdc` §2.4、§2.5
- [ ] T 联调已通过
- [ ] squash 提交信息含 **F/B/R/T 或主要改动** 列表（见 git-workflow「合并说明」）
- [ ] 已 **squash** 合入 `master` 并推送
- [ ] 已删除本地 / 远程 `feature/{表名}`

## 合并前（update）

- [ ] 改动已自测（`/project-test {scope}` 或手工）
- [ ] 主提交为 `feat(scope): …` 或 `refactor(scope): …`（**非** `fix` type；允许少量 `chore`/`docs` 配套）
- [ ] **未**混入其它业务表（跨表禁止；同交付 `chore(cursor)` 允许）
- [ ] 已准备 **合并说明**（merge `-m` 正文或 PR/回复中的「本次更新」列表，见 git-workflow「合并说明」）
- [ ] 已 **merge --no-ff**（或 squash）合入 `master` 并推送
- [ ] 已删除本地 / 远程 `update/...` 分支

## 合并前（fix）

- [ ] 改动已自测（页面 + API）
- [ ] 提交为 `fix(scope): …` 格式
- [ ] merge / squash 信息中已简述 **修了什么**（见 git-workflow「合并说明」）
- [ ] 已合入 `master` 并推送（merge 或 squash 均可）
- [ ] 已删除本地 / 远程 `fix/...` 分支
- [ ] **未**要求进度文件（fix 不使用 `docs/temp/*-module-progress.md`）

## 合并前（chore）

- [ ] 仅含工具链 / `.cursor` 等改动
- [ ] 已合入 `master` 并删除 `chore/...` 分支

## 禁止（再次强调）

- **`on` 时**未指定层却一次做完 F→B→R→T
- 跳过 `team` 做 `player_match_stat`
- 全项目「先所有前端」
- Controller 做页面路由
- 新 API 仿照 `AlphaController`
- 表名作为长期分支；多分支 cherry-pick 同一修复
- **跨业务表**混在同一分支；`chore/*` 夹带整块新业务
