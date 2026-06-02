package me.zzyrdcwh.hltv.controller;

import me.zzyrdcwh.hltv.result.Result;
import me.zzyrdcwh.hltv.service.PlayerService;
import me.zzyrdcwh.hltv.service.TeamService;
import me.zzyrdcwh.hltv.vo.PlayerVO;
import me.zzyrdcwh.hltv.vo.TeamDetailVO;
import me.zzyrdcwh.hltv.vo.TeamMatchEntryVO;
import me.zzyrdcwh.hltv.vo.TeamVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/team")
public class TeamController {

    @Autowired
    private TeamService teamService;

    @Autowired
    private PlayerService playerService;

    /**
     * 获取全部战队列表（按积分降序，含排名）
     */
    @GetMapping("/list")
    public Result<List<TeamVO>> list() {
        List<TeamVO> teams = teamService.getAllTeams();
        return Result.success(teams);
    }

    /**
     * 获取战队队员列表（按昵称首字母升序）
     */
    @GetMapping("/{tid}/players")
    public Result<List<PlayerVO>> players(@PathVariable int tid) {
        if (!teamService.exists(tid)) {
            return Result.fail("战队不存在");
        }
        List<PlayerVO> players = playerService.getPlayersByTid(tid);
        return Result.success(players);
    }

    /**
     * 获取战队比赛记录（战队视角，按时间降序）
     */
    @GetMapping("/{tid}/matches")
    public Result<List<TeamMatchEntryVO>> matches(@PathVariable int tid) {
        if (!teamService.exists(tid)) {
            return Result.fail("战队不存在");
        }
        return Result.success(teamService.getTeamMatches(tid));
    }

    /**
     * 根据战队 ID 获取详情
     */
    @GetMapping("/{tid}")
    public Result<TeamDetailVO> detail(@PathVariable int tid) {
        TeamDetailVO team = teamService.getTeamById(tid);
        if (team == null) {
            return Result.fail("战队不存在");
        }
        return Result.success(team);
    }
}
