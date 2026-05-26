package me.zzyrdcwh.hltv.dao;

import me.zzyrdcwh.hltv.entity.Team;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

@Mapper
public interface TeamMapper {

    int insertTeam(Team team);

    Team selectTeamByTid(int tid);

    Team selectTeamByTname(String tname);

    int updatePointByTid(@Param("tid") int tid, @Param("point") int point);

    int updatePointByTname(@Param("tname") String tname, @Param("point") int point);

    java.util.List<Team> selectAllTeams();

}

