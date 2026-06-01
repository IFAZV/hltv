package me.zzyrdcwh.hltv.dao;

import me.zzyrdcwh.hltv.entity.MatchStat;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface MatchStatMapper {

    int insertMatchStat(MatchStat matchStat);

    List<MatchStat> selectMatchStatsByMatchId(int matchId);

    MatchStat selectMatchStatByStatId(int statId);

    int updateTeam1RoundByStatId(int statId, int team1Round);

    int updateTeam2RoundByStatId(int statId, int team2Round);

    int updateWinningTidByStatId(int statId, int winningTid);



}
