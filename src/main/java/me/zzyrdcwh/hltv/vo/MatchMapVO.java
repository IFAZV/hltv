package me.zzyrdcwh.hltv.vo;

import me.zzyrdcwh.hltv.entity.MatchStat;

import java.util.ArrayList;
import java.util.List;

/**
 * 比赛小局（地图）展示 VO
 */
public class MatchMapVO {

    private int statId;
    private String mapName;
    private int team1Round;
    private int team2Round;
    private Integer winningTid;
    private List<PlayerMatchStatEntryVO> players = new ArrayList<>();

    public MatchMapVO() {
    }

    public MatchMapVO(MatchStat stat) {
        this.statId = stat.getStatId();
        this.mapName = stat.getMapName();
        this.team1Round = stat.getTeam1Round();
        this.team2Round = stat.getTeam2Round();
        this.winningTid = stat.getWinningTid();
    }

    public int getStatId() {
        return statId;
    }

    public void setStatId(int statId) {
        this.statId = statId;
    }

    public String getMapName() {
        return mapName;
    }

    public void setMapName(String mapName) {
        this.mapName = mapName;
    }

    public int getTeam1Round() {
        return team1Round;
    }

    public void setTeam1Round(int team1Round) {
        this.team1Round = team1Round;
    }

    public int getTeam2Round() {
        return team2Round;
    }

    public void setTeam2Round(int team2Round) {
        this.team2Round = team2Round;
    }

    public Integer getWinningTid() {
        return winningTid;
    }

    public void setWinningTid(Integer winningTid) {
        this.winningTid = winningTid;
    }

    public List<PlayerMatchStatEntryVO> getPlayers() {
        return players;
    }

    public void setPlayers(List<PlayerMatchStatEntryVO> players) {
        this.players = players;
    }
}
