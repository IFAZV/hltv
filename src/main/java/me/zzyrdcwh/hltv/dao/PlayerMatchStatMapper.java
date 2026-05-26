package me.zzyrdcwh.hltv.dao;

import me.zzyrdcwh.hltv.entity.PlayerMatchStat;
import org.apache.ibatis.annotations.Mapper;

@Mapper
public interface PlayerMatchStatMapper {

    int insertPlayerMatchStat(PlayerMatchStat playerMatchStat);

    PlayerMatchStat selsctPlayerMatchStatByPlayerMatchStatId(int playerMatchStatId);

    int updatePlayerMatchStatByPlayerMatchStatId(int playerMatchStatId);

}
