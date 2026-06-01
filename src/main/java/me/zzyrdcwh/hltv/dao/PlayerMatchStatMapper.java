package me.zzyrdcwh.hltv.dao;

import me.zzyrdcwh.hltv.entity.PlayerMatchStat;
import org.apache.ibatis.annotations.Mapper;

import java.util.List;

@Mapper
public interface PlayerMatchStatMapper {

    int insertPlayerMatchStat(PlayerMatchStat playerMatchStat);

    List<PlayerMatchStat> selectPlayerMatchStatsByMatchId(int matchId);

    PlayerMatchStat selsctPlayerMatchStatByPlayerMatchStatId(int playerMatchStatId);

    int updatePlayerMatchStatByPlayerMatchStatId(int playerMatchStatId);

}
