package me.zzyrdcwh.hltv.service;

import me.zzyrdcwh.hltv.dao.TeamMapper;
import me.zzyrdcwh.hltv.dao.TournamentMapper;
import me.zzyrdcwh.hltv.dao.TournamentTeamMapper;
import me.zzyrdcwh.hltv.entity.Team;
import me.zzyrdcwh.hltv.entity.Tournament;
import me.zzyrdcwh.hltv.entity.TournamentTeam;
import me.zzyrdcwh.hltv.vo.TournamentDetailVO;
import me.zzyrdcwh.hltv.vo.TournamentMajorStageVO;
import me.zzyrdcwh.hltv.vo.TournamentMajorVO;
import me.zzyrdcwh.hltv.vo.TournamentTeamEntryVO;
import me.zzyrdcwh.hltv.vo.TournamentVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Service
public class TournamentService {

    private static final int TEAM_PAGE_LIMIT = 100;

    @Autowired
    private TournamentMapper tournamentMapper;

    @Autowired
    private TournamentTeamMapper tournamentTeamMapper;

    @Autowired
    private TeamMapper teamMapper;

    /**
     * 获取全部赛事列表（按开始时间降序）
     */
    public List<TournamentVO> getAllTournaments() {
        List<Tournament> tournaments = tournamentMapper.selectAllTournaments();
        List<TournamentVO> result = new ArrayList<>(tournaments.size());
        for (Tournament tournament : tournaments) {
            result.add(new TournamentVO(tournament));
        }
        return result;
    }

    /**
     * 根据赛事 ID 获取详情（含参赛队伍）
     */
    public TournamentDetailVO getTournamentById(int tournamentId) {
        Tournament tournament = tournamentMapper.selectTournamentByTournamentId(tournamentId);
        if (tournament == null) {
            return null;
        }
        List<TournamentTeamEntryVO> teams = loadTeamsForTournament(tournamentId);
        return new TournamentDetailVO(tournament, teams);
    }

    /**
     * 获取 Major 赛事三阶段分布（Stage1 / Stage2 / Stage3+Playoffs）
     */
    public TournamentMajorVO getMajorStages(int tournamentId) {
        Tournament tournament = tournamentMapper.selectTournamentByTournamentId(tournamentId);
        if (tournament == null) {
            return null;
        }

        List<TournamentTeam> entries = tournamentTeamMapper.selectTournamentTeamByTournamentId(
                tournamentId, 0, TEAM_PAGE_LIMIT);
        Map<Integer, Team> teamMap = loadTeamMap();

        // 转换为 VO
        List<TournamentTeamEntryVO> allTeams = new ArrayList<>(entries.size());
        for (TournamentTeam entry : entries) {
            allTeams.add(new TournamentTeamEntryVO(entry, teamMap.get(entry.getTid())));
        }

        // 进阶名次集合（表示队伍打入了下一阶段）
        Set<String> advancedPlacements = new HashSet<>();
        advancedPlacements.add("S2");
        advancedPlacements.add("S3");
        advancedPlacements.add("QF");
        advancedPlacements.add("SF");
        advancedPlacements.add("RU");
        advancedPlacements.add("CH");

        // 季后赛名次集合（Stage 3 + Playoffs）
        Set<String> playoffPlacements = new HashSet<>();
        playoffPlacements.add("S3");
        playoffPlacements.add("QF");
        playoffPlacements.add("SF");
        playoffPlacements.add("RU");
        playoffPlacements.add("CH");

        // Stage 1 (Opening Stage): entry_stage = 'S1'
        List<TournamentTeamEntryVO> stage1Teams = new ArrayList<>();
        // Stage 2 (Elimination Stage): entry_stage = 'S2' OR (entry_stage='S1' AND survived Stage1)
        List<TournamentTeamEntryVO> stage2Teams = new ArrayList<>();
        // Stage 3 + Playoffs: placement IN playoff
        List<TournamentTeamEntryVO> stage3Teams = new ArrayList<>();

        for (TournamentTeamEntryVO team : allTeams) {
            String es = team.getEntryStage();
            String pl = team.getPlacement();

            // Stage 1
            if ("S1".equals(es)) {
                stage1Teams.add(team);
            }

            // Stage 2
            if ("S2".equals(es) || ("S1".equals(es) && advancedPlacements.contains(pl))) {
                stage2Teams.add(team);
            }

            // Stage 3 + Playoffs
            if (playoffPlacements.contains(pl)) {
                stage3Teams.add(team);
            }
        }

        // 按名次排序
        Comparator<TournamentTeamEntryVO> placementComparator = Comparator.comparingInt(
                t -> getPlacementRank(t.getPlacement()));
        stage1Teams.sort(placementComparator);
        stage2Teams.sort(placementComparator);
        stage3Teams.sort(placementComparator);

        List<TournamentMajorStageVO> stages = new ArrayList<>(3);
        stages.add(new TournamentMajorStageVO("Stage 1", "Opening Stage", stage1Teams));
        stages.add(new TournamentMajorStageVO("Stage 2", "Elimination Stage", stage2Teams));
        stages.add(new TournamentMajorStageVO("Stage 3", "Playoffs", stage3Teams));

        return new TournamentMajorVO(tournamentId, tournament.getTournamentName(),
                tournament.getType(), stages);
    }

    /**
     * 名次 → 排序权重（越小越靠前）
     */
    private static int getPlacementRank(String placement) {
        if (placement == null) return 99;
        switch (placement) {
            case "CH": return 1;
            case "RU": return 2;
            case "SF": return 3;
            case "QF": return 4;
            case "S3": return 5;
            case "S2": return 6;
            case "S1": return 7;
            default: return 99;
        }
    }

    private List<TournamentTeamEntryVO> loadTeamsForTournament(int tournamentId) {
        List<TournamentTeam> entries = tournamentTeamMapper.selectTournamentTeamByTournamentId(
                tournamentId, 0, TEAM_PAGE_LIMIT);
        Map<Integer, Team> teamByTid = loadTeamMap();

        List<TournamentTeamEntryVO> result = new ArrayList<>(entries.size());
        for (TournamentTeam entry : entries) {
            result.add(new TournamentTeamEntryVO(entry, teamByTid.get(entry.getTid())));
        }
        return result;
    }

    private Map<Integer, Team> loadTeamMap() {
        List<Team> teams = teamMapper.selectAllTeams();
        Map<Integer, Team> map = new HashMap<>(teams.size());
        for (Team team : teams) {
            map.put(team.getTid(), team);
        }
        return map;
    }
}
