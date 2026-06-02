package me.zzyrdcwh.hltv.service;

import me.zzyrdcwh.hltv.dao.PlayerMapper;
import me.zzyrdcwh.hltv.dao.PlayerMatchStatMapper;
import me.zzyrdcwh.hltv.dao.TeamMapper;
import me.zzyrdcwh.hltv.entity.Player;
import me.zzyrdcwh.hltv.entity.PlayerRecentMapRow;
import me.zzyrdcwh.hltv.entity.Team;
import me.zzyrdcwh.hltv.vo.PlayerDetailVO;
import me.zzyrdcwh.hltv.vo.PlayerMapStatVO;
import me.zzyrdcwh.hltv.vo.PlayerRatingCompareVO;
import me.zzyrdcwh.hltv.vo.PlayerVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class PlayerService {

    private static final int RECENT_MAP_LIMIT = 8;

    @Autowired
    private PlayerMapper playerMapper;

    @Autowired
    private TeamMapper teamMapper;

    @Autowired
    private PlayerMatchStatMapper playerMatchStatMapper;

    /**
     * 获取全部选手列表（按 Rating 降序，附带排名与战队信息）
     */
    public List<PlayerVO> getAllPlayers() {
        List<Player> players = playerMapper.selectAllPlayers();
        Map<Integer, Team> teamByTid = loadTeamMap();

        List<PlayerVO> result = new ArrayList<>(players.size());
        for (int i = 0; i < players.size(); i++) {
            Player player = players.get(i);
            Team team = teamByTid.get(player.getTid());
            result.add(new PlayerVO(player, team, i + 1));
        }
        return result;
    }

    /**
     * 获取指定战队的队员列表（按昵称首字母升序，队内序号从 1 起）
     */
    public List<PlayerVO> getPlayersByTid(int tid) {
        Team team = teamMapper.selectTeamByTid(tid);
        if (team == null) {
            return new ArrayList<>();
        }
        List<Player> players = playerMapper.selectPlayersByTid(tid);
        List<PlayerVO> result = new ArrayList<>(players.size());
        for (int i = 0; i < players.size(); i++) {
            result.add(new PlayerVO(players.get(i), team, i + 1));
        }
        return result;
    }

    /**
     * 根据选手 ID 获取详情（基础信息）
     */
    public PlayerDetailVO getPlayerById(int pid) {
        Player player = playerMapper.selectPlayerByPid(pid);
        if (player == null) {
            return null;
        }
        Team team = player.getTid() > 0 ? teamMapper.selectTeamByTid(player.getTid()) : null;
        int rank = findRankByPid(pid);
        return new PlayerDetailVO(player, team, rank);
    }

    public boolean exists(int pid) {
        return playerMapper.selectPlayerByPid(pid) != null;
    }

    /**
     * 选手 Rating 与所属战队均值对比
     */
    public PlayerRatingCompareVO getRatingCompare(int pid) {
        Player player = playerMapper.selectPlayerByPid(pid);
        if (player == null) {
            return null;
        }
        Team team = player.getTid() > 0 ? teamMapper.selectTeamByTid(player.getTid()) : null;
        PlayerRatingCompareVO vo = new PlayerRatingCompareVO();
        vo.setPlayerRating(player.getPlayerRating());
        vo.setTeamAvgRating(computeTeamAvgRating(player.getTid()));
        vo.setTid(player.getTid());
        if (team != null) {
            vo.setTname(team.getTname());
        }
        return vo;
    }

    /**
     * 选手近期小局表现（最多 8 条）
     */
    public List<PlayerMapStatVO> getRecentMaps(int pid) {
        return loadRecentMaps(pid);
    }

    private double computeTeamAvgRating(int tid) {
        if (tid <= 0) {
            return 0;
        }
        List<Player> teammates = playerMapper.selectPlayersByTid(tid);
        if (teammates.isEmpty()) {
            return 0;
        }
        double sum = 0;
        for (Player teammate : teammates) {
            sum += teammate.getPlayerRating();
        }
        return sum / teammates.size();
    }

    private List<PlayerMapStatVO> loadRecentMaps(int pid) {
        List<PlayerRecentMapRow> rows = playerMatchStatMapper.selectRecentMapStatsByPid(pid);
        List<PlayerMapStatVO> result = new ArrayList<>();
        int limit = Math.min(rows.size(), RECENT_MAP_LIMIT);
        for (int i = 0; i < limit; i++) {
            result.add(toMapStatVo(rows.get(i)));
        }
        return result;
    }

    private PlayerMapStatVO toMapStatVo(PlayerRecentMapRow row) {
        PlayerMapStatVO vo = new PlayerMapStatVO();
        vo.setMatchId(row.getMatchId());
        vo.setMapName(row.getMapName());
        vo.setTournamentName(row.getTournamentName());
        vo.setMatchTime(row.getMatchTime());
        vo.setRating(row.getRating());
        vo.setKill(row.getKill());
        vo.setDeath(row.getDeath());
        vo.setKast(row.getKast());
        vo.setAdr(row.getAdr());
        vo.setWon(row.isWon());
        return vo;
    }

    private int findRankByPid(int pid) {
        List<Player> players = playerMapper.selectAllPlayers();
        for (int i = 0; i < players.size(); i++) {
            if (players.get(i).getPid() == pid) {
                return i + 1;
            }
        }
        return 0;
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
