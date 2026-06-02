package me.zzyrdcwh.hltv.dao;

import me.zzyrdcwh.hltv.entity.Matches;
import me.zzyrdcwh.hltv.entity.Team;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface MatchesMapper {

    int insertMatch(Matches matches);

    List<Matches> selectAllMatches();

    List<Matches> selectMatchesByTournamentId(@Param("tournamentId") int tournamentId);

    List<Matches> selectMatchesByTid(@Param("tid") int tid);

    Matches selectMatchByMatchId(int matchId);

    int updateTeam1PointByMatchId(@Param("matchId") int matchId, @Param("team1Point")int team1Point);

    int updateTeam2PointByMatchId(@Param("matchId") int matchId, @Param("team2Point")int team2Point);

    int updateWinnerTidByMatchId(@Param("matchId") int matchId, @Param("winnerTid")int winnerTid);

    int updateStatusByMatchId(@Param("matchId") int matchId,  @Param("status")int status);

}
