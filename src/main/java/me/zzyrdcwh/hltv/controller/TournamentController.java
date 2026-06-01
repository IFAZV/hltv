package me.zzyrdcwh.hltv.controller;

import me.zzyrdcwh.hltv.result.Result;
import me.zzyrdcwh.hltv.service.MatchesService;
import me.zzyrdcwh.hltv.service.TournamentService;
import me.zzyrdcwh.hltv.vo.MatchesVO;
import me.zzyrdcwh.hltv.vo.TournamentDetailVO;
import me.zzyrdcwh.hltv.vo.TournamentMajorVO;
import me.zzyrdcwh.hltv.vo.TournamentVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/tournament")
public class TournamentController {

    @Autowired
    private TournamentService tournamentService;

    @Autowired
    private MatchesService matchesService;

    /**
     * 获取全部赛事列表（按开始时间降序）
     */
    @GetMapping("/list")
    public Result<List<TournamentVO>> list() {
        List<TournamentVO> tournaments = tournamentService.getAllTournaments();
        return Result.success(tournaments);
    }

    /**
     * 根据赛事 ID 获取详情
     */
    @GetMapping("/{tournamentId}")
    public Result<TournamentDetailVO> detail(@PathVariable int tournamentId) {
        TournamentDetailVO tournament = tournamentService.getTournamentById(tournamentId);
        if (tournament == null) {
            return Result.fail("赛事不存在");
        }
        return Result.success(tournament);
    }

    /**
     * 获取 Major 赛事三阶段分组（Stage1 / Stage2 / Stage3+Playoffs）
     */
    @GetMapping("/{tournamentId}/major-stages")
    public Result<TournamentMajorVO> majorStages(@PathVariable int tournamentId) {
        TournamentMajorVO stages = tournamentService.getMajorStages(tournamentId);
        if (stages == null) {
            return Result.fail("赛事不存在");
        }
        return Result.success(stages);
    }

    /**
     * 获取指定赛事下的全部比赛（按比赛时间降序）
     */
    @GetMapping("/{tournamentId}/matches")
    public Result<List<MatchesVO>> matches(@PathVariable int tournamentId) {
        if (tournamentService.getTournamentById(tournamentId) == null) {
            return Result.fail("赛事不存在");
        }
        return Result.success(matchesService.getMatchesByTournamentId(tournamentId));
    }
}
