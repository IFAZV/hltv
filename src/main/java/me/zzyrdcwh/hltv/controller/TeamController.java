package me.zzyrdcwh.hltv.controller;

import me.zzyrdcwh.hltv.result.Result;
import me.zzyrdcwh.hltv.service.TeamService;
import me.zzyrdcwh.hltv.vo.TeamDetailVO;
import me.zzyrdcwh.hltv.vo.TeamVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@RestController
@RequestMapping("/team")
public class TeamController {

    @Autowired
    private TeamService teamService;

    /**
     * 获取全部战队列表（按积分降序，含排名）
     */
    @GetMapping("/list")
    public Result<List<TeamVO>> list() {
        List<TeamVO> teams = teamService.getAllTeams();
        return Result.success(teams);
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