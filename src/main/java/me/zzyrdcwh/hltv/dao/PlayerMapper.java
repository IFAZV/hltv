package me.zzyrdcwh.hltv.dao;

import me.zzyrdcwh.hltv.entity.Player;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;

@Mapper
public interface PlayerMapper {

    List<Player> selectAllPlayers();

    List<Player> selectPlayersByTid(@Param("tid") int tid);

    int insertPlayer(Player player);

    Player selectPlayerByPid(int id);

    Player selectPlayerByPname(String name);

    int updatePlayerRatingByPname(@Param("pname") String pname, @Param("playerRating") double playerRating);

    int updateTidByPname(@Param("pname")String pname, @Param("tid")int tid);

}
