package me.zzyrdcwh.hltv.controller;

import me.zzyrdcwh.hltv.result.Result;
import me.zzyrdcwh.hltv.service.MatchesService;
import me.zzyrdcwh.hltv.vo.MatchDetailVO;
import me.zzyrdcwh.hltv.vo.MatchesVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/matches")
public class MatchesController {

    @Autowired
    private MatchesService matchesService;

    /**
     * 获取全部比赛列表（按比赛时间降序）
     */
    @GetMapping("/list")
    public Result<List<MatchesVO>> list() {
        List<MatchesVO> matches = matchesService.getAllMatches();
        return Result.success(matches);
    }

    /**
     * 根据比赛 ID 获取详情（含小局与选手数据）
     */
    @GetMapping("/{matchId}")
    public Result<MatchDetailVO> detail(@PathVariable int matchId) {
        MatchDetailVO match = matchesService.getMatchById(matchId);
        if (match == null) {
            return Result.fail("比赛不存在");
        }
        return Result.success(match);
    }
}
