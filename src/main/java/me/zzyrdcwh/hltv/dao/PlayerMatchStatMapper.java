package me.zzyrdcwh.hltv.dao;

import me.zzyrdcwh.hltv.entity.PlayerMatchStat;
import me.zzyrdcwh.hltv.entity.PlayerRecentMapRow;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface PlayerMatchStatMapper {

    int insertPlayerMatchStat(PlayerMatchStat playerMatchStat);

    List<PlayerMatchStat> selectPlayerMatchStatsByMatchId(int matchId);

    List<PlayerRecentMapRow> selectRecentMapStatsByPid(int pid);

    PlayerMatchStat selsctPlayerMatchStatByPlayerMatchStatId(int playerMatchStatId);

    int updatePlayerMatchStatByPlayerMatchStatId(int playerMatchStatId);

}
