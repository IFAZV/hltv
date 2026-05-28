# Cursor 规范重构说明（master @ 2026-05-28）

本文件随 **feature 备份分支** 与 **master** 一并保留，便于对照重构前快照。

## 对照分支

| 分支 | 说明 |
|------|------|
| `feature/backup/master-before-cursor-refactor` | 重构前 master（`hltv-core` + `hltv-workflow` 双 alwaysApply） |
| `feature/backup/master-cursor-refactor-20260528` | 重构后 master 备份（与 `origin/master` 同步） |

## 本次变更摘要

### 1. Rules 瘦身与拆分

- **`hltv-core.mdc`**：保留技术栈、前后端分离、路径/API/Result、代码规范；新增 §四 模块开发时必读 skill。
- **`hltv-workflow.mdc`**：由 `alwaysApply: true` 改为迁移指针（`alwaysApply: false`），正文迁至 skill。
- **`hltv-skill-status.mdc`**（新增）：每条回复首行 `[Skill] hltv-module-dev` 或 `[Skill] 未调用`。
- **`hltv-project.mdc`**：索引 core、skill、command。

### 2. 开发流程 → 项目 Skill

目录：`.cursor/skills/hltv-module-dev/`

| 文件 | 内容 |
|------|------|
| `SKILL.md` | F→B→R→T 竖切、Git、进度文件、禁止项 |
| `roadmap.md` | 表依赖、阶段路线图 |
| `checklist.md` | 开模块 / 竖切 / 合并前检查 |
| `progress-template.md` | `docs/temp/{表名}-module-progress.md` 模板 |

触发：用户说「开发新模块」或做表模块联调时应用（`disable-model-invocation` 默认关闭，配合 core §四）。

### 3. Commands（新增）

| 命令 | 文件 |
|------|------|
| `/project-test` | `.cursor/commands/project-test.md` |

启动 Spring Boot（若未运行），可选模块参数（`team` / `player` / …）打印页面与 API 测试 URL。

## 与旧 workflow 的差异

- 常驻 token：`hltv-core` + `hltv-skill-status`，不再常驻完整 workflow 正文。
- 模块流程按需读 skill；进度与 API 现状维护在 `docs/temp/*-module-progress.md`。
