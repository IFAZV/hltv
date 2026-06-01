package me.zzyrdcwh.hltv.dao;

import me.zzyrdcwh.hltv.entity.Tournament;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.time.LocalDate;
import java.util.List;

@Mapper
public interface TournamentMapper {

    int insertTournament(Tournament tournament);

    Tournament selectTournamentByTournamentId(int tournamentId);

    List<Tournament> selectAllTournaments();

    List<Tournament> selectTournamentByTournamentSeries(@Param("series") String series,@Param("offset") int offset,@Param("limit") int limit);

    int updateStatusByTournamentId(@Param("tournamentId") int tournamentId,@Param("status") int status);

    int updateEndTimeByTournamentId(@Param("tournamentId")int tournamentId,@Param("endTime") LocalDate endTime);

}
