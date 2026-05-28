# Project Test（项目测试）

启动 HLTV Spring Boot 服务（若未运行），并根据**可选模块参数**在回复中打印可手工验证的测试 URL。

## 用法

```
/project-test
/project-test team
/project-test player
```

命令后的第一个词为**模块名**（表名，小写）。未提供时打印通用 + 已实现模块的全部 URL。

合法模块名：`team`、`player`、`tournament`、`matches`（后两者若 Controller 未实现，API 行标注「待实现」）。

## 执行步骤

1. **释放 8080 端口（优先）**  
   - 若本机 **8080 已被占用**，**直接结束占用进程**，再启动服务（不保留旧实例）。  
   - 工作目录：项目根目录；使用 Shell 工具执行（Windows / PowerShell）：
     ```powershell
     $pids = netstat -ano | Select-String ':8080\s+.*LISTENING' | ForEach-Object {
       ($_ -split '\s+')[-1]
     } | Select-Object -Unique
     foreach ($procId in $pids) {
       if ($procId -match '^\d+$' -and [int]$procId -gt 0) {
         $name = (Get-Process -Id $procId -ErrorAction SilentlyContinue).ProcessName
         Stop-Process -Id $procId -Force -ErrorAction SilentlyContinue
         Write-Output "已结束占用 8080 的进程: PID=$procId Name=$name"
       }
     }
     if (-not $pids) { Write-Output "8080 未被占用" }
     ```
   - 回复中须说明：是否曾占用、已结束的 **PID / 进程名**；若 `Stop-Process` 失败（权限不足等），写明错误并停止后续启动。  
   - 结束后可短暂等待（约 1–2s）再进入步骤 2。

2. **启动服务**  
   - 工作目录：项目根目录 `hltv`  
   - Windows（PowerShell）后台启动示例：
     ```powershell
     mvn -q spring-boot:run
     ```
   - 使用 Shell 工具时 `block_until_ms: 0` 放后台；随后轮询直至 8080 可访问或日志出现 `Started HltvApplication`（最长约 120s）。  
   - 启动失败时：检查 SQL Server、`application.properties` 数据源、是否已执行种子 SQL；若报「端口已被占用」，回到步骤 1 再次释放 8080。

3. **解析模块参数**  
   - 从用户本条消息中提取 `/project-test` 之后的第一个 token 作为 `{module}`。  
   - 无 token 则 `{module}` 为空（打印全部下表已支持项）。

4. **输出（必须包含）**  
   - 用 Markdown 表格列出 URL，列：**类型** | **URL** | **说明**  
   - 浏览器可点开的路径写完整 URL；API 注明返回 `Result` JSON。  
   - 详情页示例 ID 用 `1`（可注明「请按库中实际 id 替换」）。

## URL 对照表（host = `http://localhost:8080`）

### 通用（无模块参数时必打）

| 类型 | URL | 说明 |
|------|-----|------|
| 首页 | `http://localhost:8080/hltv/` | `index.html` |
| 首页 | `http://localhost:8080/hltv/index.html` | 静态直链 |

### `team`

| 类型 | URL | 说明 |
|------|-----|------|
| 页面 | `http://localhost:8080/hltv/team` | 战队列表 |
| 页面 | `http://localhost:8080/hltv/team/1` | 战队详情（示例 tid=1） |
| API | `http://localhost:8080/hltv/api/team/list` | 列表 JSON |
| API | `http://localhost:8080/hltv/api/team/1` | 详情 JSON |
| API | `http://localhost:8080/hltv/api/team/1/players` | 战队队员列表 JSON |

### `player`

| 类型 | URL | 说明 |
|------|-----|------|
| 页面 | `http://localhost:8080/hltv/player` | 选手列表 |
| 页面 | `http://localhost:8080/hltv/player/1` | 选手详情（需 `player-detail.html`；示例 pid=1） |
| API | `http://localhost:8080/hltv/api/player/list` | 列表 JSON |
| API | `http://localhost:8080/hltv/api/player/1` | 详情 JSON |

### `tournament`（规划，Controller 可能未就绪）

| 类型 | URL | 说明 |
|------|-----|------|
| API | `http://localhost:8080/hltv/api/tournament/list` | 待实现则标注 |
| API | `http://localhost:8080/hltv/api/tournament/1` | 主键 `tournamentId` |

### `matches`（规划）

| 类型 | URL | 说明 |
|------|-----|------|
| 页面 | `http://localhost:8080/hltv/matches/1` | `match-detail.html`（可选） |
| API | `http://localhost:8080/hltv/api/matches/1` | 主键 `matchId` |

## 输出格式示例

```markdown
## HLTV Project Test

- 8080：已释放（PID …）/ 未被占用
- 服务：已启动
- 模块参数：player（或未指定）

| 类型 | URL | 说明 |
|------|-----|------|
| 页面 | http://localhost:8080/hltv/player | … |
| API | http://localhost:8080/hltv/api/player/list | … |

### 快速验证（可选）
curl -s "http://localhost:8080/hltv/api/player/list" | head -c 500
```

## 注意

- 页面路径**不要**加 `/api`；`fetch` 与浏览器地址栏规则见 `hltv-core.mdc` §2.2。  
- 本命令用于本地联调（skill **T** 步），不修改业务代码，除非用户另要求修启动错误。
