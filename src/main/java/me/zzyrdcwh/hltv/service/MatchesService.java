package me.zzyrdcwh.hltv.service;

import me.zzyrdcwh.hltv.dao.MatchStatMapper;
import me.zzyrdcwh.hltv.dao.MatchesMapper;
import me.zzyrdcwh.hltv.dao.PlayerMapper;
import me.zzyrdcwh.hltv.dao.PlayerMatchStatMapper;
import me.zzyrdcwh.hltv.dao.TeamMapper;
import me.zzyrdcwh.hltv.dao.TournamentMapper;
import me.zzyrdcwh.hltv.entity.MatchStat;
import me.zzyrdcwh.hltv.entity.Matches;
import me.zzyrdcwh.hltv.entity.Player;
import me.zzyrdcwh.hltv.entity.PlayerMatchStat;
import me.zzyrdcwh.hltv.entity.Team;
import me.zzyrdcwh.hltv.entity.Tournament;
import me.zzyrdcwh.hltv.vo.MatchDetailVO;
import me.zzyrdcwh.hltv.vo.MatchMapVO;
import me.zzyrdcwh.hltv.vo.MatchesVO;
import me.zzyrdcwh.hltv.vo.PlayerMatchStatEntryVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class MatchesService {

    @Autowired
    private MatchesMapper matchesMapper;

    @Autowired
    private MatchStatMapper matchStatMapper;

    @Autowired
    private PlayerMatchStatMapper playerMatchStatMapper;

    @Autowired
    private TeamMapper teamMapper;

    @Autowired
    private TournamentMapper tournamentMapper;

    @Autowired
    private PlayerMapper playerMapper;

    public List<MatchesVO> getAllMatches() {
        return buildMatchesVoList(matchesMapper.selectAllMatches());
    }

    public List<MatchesVO> getMatchesByTournamentId(int tournamentId) {
        return buildMatchesVoList(matchesMapper.selectMatchesByTournamentId(tournamentId));
    }

    private List<MatchesVO> buildMatchesVoList(List<Matches> matches) {
        Map<Integer, Team> teamMap = loadTeamMap();
        Map<Integer, Tournament> tournamentMap = loadTournamentMap();

        List<MatchesVO> result = new ArrayList<>(matches.size());
        for (Matches match : matches) {
            Team team1 = teamMap.get(match.getTid1());
            Team team2 = teamMap.get(match.getTid2());
            Tournament tournament = tournamentMap.get(match.getTournamentId());
            result.add(new MatchesVO(match, tournament, team1, team2));
        }
        return result;
    }

    public MatchDetailVO getMatchById(int matchId) {
        Matches match = matchesMapper.selectMatchByMatchId(matchId);
        if (match == null) {
            return null;
        }

        Map<Integer, Team> teamMap = loadTeamMap();
        Map<Integer, Tournament> tournamentMap = loadTournamentMap();
        Map<Integer, Player> playerMap = loadPlayerMap();

        Team team1 = teamMap.get(match.getTid1());
        Team team2 = teamMap.get(match.getTid2());
        Tournament tournament = tournamentMap.get(match.getTournamentId());

        MatchDetailVO detail = new MatchDetailVO();
        detail.setMatchId(match.getMatchId());
        detail.setTournamentId(match.getTournamentId());
        detail.setTournamentName(tournament != null ? tournament.getTournamentName() : null);
        detail.setTid1(match.getTid1());
        detail.setTid2(match.getTid2());
        if (team1 != null) {
            detail.setTeam1Name(team1.getTname());
            detail.setTeam1LogoUrl(team1.getLogoUrl());
        }
        if (team2 != null) {
            detail.setTeam2Name(team2.getTname());
            detail.setTeam2LogoUrl(team2.getLogoUrl());
        }
        detail.setTeam1Point(match.getTeam1Point());
        detail.setTeam2Point(match.getTeam2Point());
        detail.setWinnerTid(match.getWinnerTid() > 0 ? match.getWinnerTid() : null);
        detail.setMatchTime(match.getMatchTime());
        detail.setBoN(match.getBoN());
        detail.setMatchStage(match.getMatchStage());
        detail.setStatus(match.getStatus());

        List<MatchStat> mapStats = matchStatMapper.selectMatchStatsByMatchId(matchId);
        List<PlayerMatchStat> playerStats = playerMatchStatMapper.selectPlayerMatchStatsByMatchId(matchId);
        Map<Integer, List<PlayerMatchStat>> statsByMap = groupPlayerStatsByStatId(playerStats);

        List<MatchMapVO> maps = new ArrayList<>(mapStats.size());
        for (MatchStat stat : mapStats) {
            MatchMapVO mapVo = new MatchMapVO(stat);
            List<PlayerMatchStat> mapPlayers = statsByMap.get(stat.getStatId());
            if (mapPlayers != null) {
                for (PlayerMatchStat playerStat : mapPlayers) {
                    Player player = playerMap.get(playerStat.getPid());
                    String teamName = resolveTeamName(player, teamMap);
                    mapVo.getPlayers().add(new PlayerMatchStatEntryVO(playerStat, player, teamName));
                }
            }
            maps.add(mapVo);
        }
        detail.setMaps(maps);
        return detail;
    }

    private Map<Integer, List<PlayerMatchStat>> groupPlayerStatsByStatId(List<PlayerMatchStat> playerStats) {
        Map<Integer, List<PlayerMatchStat>> grouped = new HashMap<>();
        for (PlayerMatchStat stat : playerStats) {
            grouped.computeIfAbsent(stat.getStatId(), key -> new ArrayList<>()).add(stat);
        }
        return grouped;
    }

    private String resolveTeamName(Player player, Map<Integer, Team> teamMap) {
        if (player == null) {
            return null;
        }
        Team team = teamMap.get(player.getTid());
        return team != null ? team.getTname() : null;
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

    private Map<Integer, Player> loadPlayerMap() {
        List<Player> players = playerMapper.selectAllPlayers();
        Map<Integer, Player> map = new HashMap<>();
        for (Player player : players) {
            map.put(player.getPid(), player);
        }
        return map;
    }
}
