package me.zzyrdcwh.hltv.dao;

import me.zzyrdcwh.hltv.entity.TournamentTeam;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface TournamentTeamMapper {

    int insertTournamentTeam(TournamentTeam tournamentTeam);

    List<TournamentTeam> selectTournamentTeamByTournamentId(@Param("tournamentId") int tournamentId, @Param("offset") int offset, @Param("limit") int limit);

    List<TournamentTeam> selectTournamentTeamByTid(@Param("tid") int tid, @Param("offset") int offset, @Param("limit") int limit);

    TournamentTeam selectTournamentTeamByTidAndTournamentId(@Param("tid") int tid, @Param("tournamentId") int tournamentId);

    int updateTournamentTeamStatusByTidAndTournamentId(@Param("tid") int tid, @Param("tournamentId") int tournamentId, @Param("status") int status);

    int updateTournamentTeamPlacementByTidAndTournamentId(@Param("tid") int tid, @Param("tournamentId") int tournamentId, @Param("placement") String placement);

}
