package me.zzyrdcwh.hltv.service;

import me.zzyrdcwh.hltv.dao.MatchStatMapper;
import me.zzyrdcwh.hltv.dao.MatchesMapper;
import me.zzyrdcwh.hltv.dao.TeamMapper;
import me.zzyrdcwh.hltv.dao.TournamentMapper;
import me.zzyrdcwh.hltv.dao.TournamentTeamMapper;
import me.zzyrdcwh.hltv.entity.MatchStat;
import me.zzyrdcwh.hltv.entity.Matches;
import me.zzyrdcwh.hltv.entity.Team;
import me.zzyrdcwh.hltv.entity.Tournament;
import me.zzyrdcwh.hltv.entity.TournamentTeam;
import me.zzyrdcwh.hltv.vo.TeamAchievementVO;
import me.zzyrdcwh.hltv.vo.TeamDetailVO;
import me.zzyrdcwh.hltv.vo.TeamMapStatVO;
import me.zzyrdcwh.hltv.vo.TeamMatchEntryVO;
import me.zzyrdcwh.hltv.vo.TeamStatsVO;
import me.zzyrdcwh.hltv.vo.TeamVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

@Service
public class TeamService {

    private static final int RECENT_FORM_LIMIT = 5;
    private static final int FINISHED_STATUS = 2;
    private static final Set<String> ACHIEVEMENT_PLACEMENTS = new HashSet<String>();

    static {
        ACHIEVEMENT_PLACEMENTS.add("CH");
        ACHIEVEMENT_PLACEMENTS.add("RU");
        ACHIEVEMENT_PLACEMENTS.add("SF");
        ACHIEVEMENT_PLACEMENTS.add("QF");
    }

    private static final Map<String, String> PLACEMENT_LABELS = new HashMap<String, String>();

    static {
        PLACEMENT_LABELS.put("CH", "冠军");
        PLACEMENT_LABELS.put("RU", "亚军");
        PLACEMENT_LABELS.put("SF", "四强");
        PLACEMENT_LABELS.put("QF", "八强");
        PLACEMENT_LABELS.put("S3", "季后赛");
        PLACEMENT_LABELS.put("S2", "淘汰赛");
        PLACEMENT_LABELS.put("S1", "揭幕战");
    }

    @Autowired
    private TeamMapper teamMapper;

    @Autowired
    private MatchesMapper matchesMapper;

    @Autowired
    private MatchStatMapper matchStatMapper;

    @Autowired
    private TournamentTeamMapper tournamentTeamMapper;

    @Autowired
    private TournamentMapper tournamentMapper;

    /**
     * 获取全部战队列表（按积分降序，附带排名）
     */
    public List<TeamVO> getAllTeams() {
        List<Team> teams = teamMapper.selectAllTeams();
        List<TeamVO> result = new ArrayList<>(teams.size());
        for (int i = 0; i < teams.size(); i++) {
            result.add(new TeamVO(teams.get(i), i + 1));
        }
        return result;
    }

    /**
     * 战队是否存在
     */
    public boolean exists(int tid) {
        return teamMapper.selectTeamByTid(tid) != null;
    }

    /**
     * 根据战队 ID 获取详情（含排名、统计、地图、荣誉）
     */
    public TeamDetailVO getTeamById(int tid) {
        Team team = teamMapper.selectTeamByTid(tid);
        if (team == null) {
            return null;
        }

        TeamDetailVO detail = new TeamDetailVO(team);
        detail.setRank(resolveRank(tid));

        Map<Integer, Team> teamMap = loadTeamMap();
        Map<Integer, Tournament> tournamentMap = loadTournamentMap();
        List<Matches> matches = matchesMapper.selectMatchesByTid(tid);

        detail.setStats(buildStats(tid, matches));
        detail.setMaps(buildMapStats(tid, matches));
        detail.setAchievements(buildAchievements(tid, tournamentMap));

        return detail;
    }

    /**
     * 获取战队比赛记录（战队视角，按时间降序）
     */
    public List<TeamMatchEntryVO> getTeamMatches(int tid) {
        if (teamMapper.selectTeamByTid(tid) == null) {
            return Collections.emptyList();
        }

        Map<Integer, Team> teamMap = loadTeamMap();
        Map<Integer, Tournament> tournamentMap = loadTournamentMap();
        List<Matches> matches = matchesMapper.selectMatchesByTid(tid);
        List<TeamMatchEntryVO> result = new ArrayList<>(matches.size());

        for (Matches match : matches) {
            result.add(toTeamMatchEntry(tid, match, teamMap, tournamentMap));
        }
        return result;
    }

    private int resolveRank(int tid) {
        List<Team> teams = teamMapper.selectAllTeams();
        for (int i = 0; i < teams.size(); i++) {
            if (teams.get(i).getTid() == tid) {
                return i + 1;
            }
        }
        return 0;
    }

    private TeamStatsVO buildStats(int tid, List<Matches> matches) {
        TeamStatsVO stats = new TeamStatsVO();
        List<Matches> finished = filterFinished(matches);

        stats.setTotalMatches(finished.size());

        int wins = 0;
        for (Matches match : finished) {
            if ("win".equals(resolveMatchResult(tid, match))) {
                wins++;
            }
        }
        if (!finished.isEmpty()) {
            stats.setRecentWinRate(Math.round(wins * 1000.0 / finished.size()) / 10.0);
        }

        stats.setMapWins(countMapWins(tid, finished));
        stats.setRecentForm(buildRecentForm(tid, finished));
        return stats;
    }

    private List<TeamMapStatVO> buildMapStats(int tid, List<Matches> matches) {
        Map<String, int[]> counters = new HashMap<String, int[]>();
        for (Matches match : filterFinished(matches)) {
            List<MatchStat> mapStats = matchStatMapper.selectMatchStatsByMatchId(match.getMatchId());
            for (MatchStat stat : mapStats) {
                String mapName = stat.getMapName();
                if (mapName == null || mapName.trim().isEmpty()) {
                    continue;
                }
                int[] pair = counters.computeIfAbsent(mapName, key -> new int[]{0, 0});
                pair[1]++;
                if (isMapWin(tid, match, stat)) {
                    pair[0]++;
                }
            }
        }

        List<TeamMapStatVO> result = new ArrayList<>(counters.size());
        for (Map.Entry<String, int[]> entry : counters.entrySet()) {
            int wins = entry.getValue()[0];
            int played = entry.getValue()[1];
            TeamMapStatVO vo = new TeamMapStatVO();
            vo.setMapName(entry.getKey());
            vo.setWins(wins);
            vo.setPlayed(played);
            vo.setWinRate(played > 0 ? (int) Math.round(wins * 100.0 / played) : 0);
            result.add(vo);
        }

        result.sort(new Comparator<TeamMapStatVO>() {
            @Override
            public int compare(TeamMapStatVO a, TeamMapStatVO b) {
                int byPlayed = Integer.compare(b.getPlayed(), a.getPlayed());
                if (byPlayed != 0) {
                    return byPlayed;
                }
                return Integer.compare(b.getWinRate(), a.getWinRate());
            }
        });
        return result;
    }

    private List<TeamAchievementVO> buildAchievements(int tid, Map<Integer, Tournament> tournamentMap) {
        List<TournamentTeam> entries = tournamentTeamMapper.selectTournamentTeamByTid(tid, 0, 200);
        List<TeamAchievementVO> result = new ArrayList<>();

        for (TournamentTeam entry : entries) {
            String placement = entry.getPlacement();
            if (placement == null || !ACHIEVEMENT_PLACEMENTS.contains(placement)) {
                continue;
            }
            Tournament tournament = tournamentMap.get(entry.getTournamentId());
            if (tournament == null) {
                continue;
            }

            TeamAchievementVO vo = new TeamAchievementVO();
            vo.setTournamentId(entry.getTournamentId());
            vo.setTournamentName(tournament.getTournamentName());
            vo.setPlacement(placement);
            vo.setPlacementLabel(PLACEMENT_LABELS.get(placement));
            vo.setStartTime(tournament.getStartTime());
            vo.setEndTime(tournament.getEndTime());
            result.add(vo);
        }

        result.sort(new Comparator<TeamAchievementVO>() {
            @Override
            public int compare(TeamAchievementVO a, TeamAchievementVO b) {
                if (a.getEndTime() == null && b.getEndTime() == null) {
                    return 0;
                }
                if (a.getEndTime() == null) {
                    return 1;
                }
                if (b.getEndTime() == null) {
                    return -1;
                }
                return b.getEndTime().compareTo(a.getEndTime());
            }
        });
        return result;
    }

    private TeamMatchEntryVO toTeamMatchEntry(int tid, Matches match,
                                              Map<Integer, Team> teamMap,
                                              Map<Integer, Tournament> tournamentMap) {
        boolean teamIsFirst = match.getTid1() == tid;
        Team opponent = teamMap.get(teamIsFirst ? match.getTid2() : match.getTid1());
        Tournament tournament = tournamentMap.get(match.getTournamentId());

        TeamMatchEntryVO vo = new TeamMatchEntryVO();
        vo.setMatchId(match.getMatchId());
        vo.setTournamentId(match.getTournamentId());
        vo.setTournamentName(tournament != null ? tournament.getTournamentName() : null);
        vo.setOpponentTid(teamIsFirst ? match.getTid2() : match.getTid1());
        if (opponent != null) {
            vo.setOpponentName(opponent.getTname());
            vo.setOpponentLogoUrl(opponent.getLogoUrl());
        }
        vo.setTeamScore(teamIsFirst ? match.getTeam1Point() : match.getTeam2Point());
        vo.setOpponentScore(teamIsFirst ? match.getTeam2Point() : match.getTeam1Point());
        vo.setMatchTime(match.getMatchTime());
        vo.setMatchStage(match.getMatchStage());
        vo.setBoN(match.getBoN());
        vo.setResult(resolveMatchResult(tid, match));
        return vo;
    }

    private String resolveMatchResult(int tid, Matches match) {
        if (match.getStatus() != FINISHED_STATUS) {
            return "pending";
        }
        if (match.getWinnerTid() == tid) {
            return "win";
        }
        if (match.getWinnerTid() > 0) {
            return "loss";
        }
        return "pending";
    }

    private List<Matches> filterFinished(List<Matches> matches) {
        List<Matches> finished = new ArrayList<>();
        for (Matches match : matches) {
            if (match.getStatus() == FINISHED_STATUS) {
                finished.add(match);
            }
        }
        return finished;
    }

    private int countMapWins(int tid, List<Matches> finishedMatches) {
        int wins = 0;
        for (Matches match : finishedMatches) {
            List<MatchStat> mapStats = matchStatMapper.selectMatchStatsByMatchId(match.getMatchId());
            for (MatchStat stat : mapStats) {
                if (isMapWin(tid, match, stat)) {
                    wins++;
                }
            }
        }
        return wins;
    }

    private boolean isMapWin(int tid, Matches match, MatchStat stat) {
        if (stat.getWinningTid() != null && stat.getWinningTid() > 0) {
            return stat.getWinningTid() == tid;
        }
        boolean teamIsFirst = match.getTid1() == tid;
        int teamRound = teamIsFirst ? stat.getTeam1Round() : stat.getTeam2Round();
        int oppRound = teamIsFirst ? stat.getTeam2Round() : stat.getTeam1Round();
        return teamRound > oppRound;
    }

    private String buildRecentForm(int tid, List<Matches> finishedMatches) {
        if (finishedMatches.isEmpty()) {
            return "暂无战绩";
        }

        int streak = 0;
        String streakType = null;
        int limit = Math.min(RECENT_FORM_LIMIT, finishedMatches.size());
        for (int i = 0; i < limit; i++) {
            String result = resolveMatchResult(tid, finishedMatches.get(i));
            if ("pending".equals(result)) {
                continue;
            }
            if (streakType == null) {
                streakType = result;
                streak = 1;
            } else if (result.equals(streakType)) {
                streak++;
            } else {
                break;
            }
        }

        if (streak >= 2 && streakType != null) {
            return streak + ("win".equals(streakType) ? " 连胜" : " 连败");
        }

        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < limit; i++) {
            String result = resolveMatchResult(tid, finishedMatches.get(i));
            if ("pending".equals(result)) {
                continue;
            }
            if (sb.length() > 0) {
                sb.append(' ');
            }
            sb.append("win".equals(result) ? 'W' : 'L');
        }
        return sb.length() > 0 ? sb.toString() : "暂无战绩";
    }

    private Map<Integer, Team> loadTeamMap() {
        List<Team> teams = teamMapper.selectAllTeams();
        Map<Integer, Team> map = new HashMap<>();
        for (Team team : teams) {
            map.put(team.getTid(), team);
        }
        return map;
    }

    private Map<Integer, Tournament> loadTournamentMap() {
        List<Tournament> tournaments = tournamentMapper.selectAllTournaments();
        Map<Integer, Tournament> map = new HashMap<>();
        for (Tournament tournament : tournaments) {
            map.put(tournament.getTournamentId(), tournament);
        }
        return map;
    }
}
