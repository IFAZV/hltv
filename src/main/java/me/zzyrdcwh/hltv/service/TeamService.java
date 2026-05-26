package me.zzyrdcwh.hltv.service;

import me.zzyrdcwh.hltv.dao.TeamMapper;
import me.zzyrdcwh.hltv.entity.Team;
import me.zzyrdcwh.hltv.vo.TeamDetailVO;
import me.zzyrdcwh.hltv.vo.TeamVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.ArrayList;
import java.util.List;

@Service
public class TeamService {

    @Autowired
    private TeamMapper teamMapper;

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
     * 根据战队 ID 获取详情
     */
    public TeamDetailVO getTeamById(int tid) {
        Team team = teamMapper.selectTeamByTid(tid);
        if (team == null) {
            return null;
        }
        return new TeamDetailVO(team);
    }
}
