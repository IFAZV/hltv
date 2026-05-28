package me.zzyrdcwh.hltv.service;

import me.zzyrdcwh.hltv.dao.PlayerMapper;
import me.zzyrdcwh.hltv.dao.TeamMapper;
import me.zzyrdcwh.hltv.entity.Player;
import me.zzyrdcwh.hltv.entity.Team;
import me.zzyrdcwh.hltv.vo.PlayerDetailVO;
import me.zzyrdcwh.hltv.vo.PlayerVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class PlayerService {

    @Autowired
    private PlayerMapper playerMapper;

    @Autowired
    private TeamMapper teamMapper;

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
     * 根据选手 ID 获取详情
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
