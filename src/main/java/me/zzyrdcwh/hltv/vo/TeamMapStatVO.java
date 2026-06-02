package me.zzyrdcwh.hltv.vo;

/**
 * 战队单张地图表现 VO
 */
public class TeamMapStatVO {

    private String mapName;
    private int played;
    private int wins;
    /** 胜率 0–100 */
    private int winRate;

    public String getMapName() {
        return mapName;
    }

    public void setMapName(String mapName) {
        this.mapName = mapName;
    }

    public int getPlayed() {
        return played;
    }

    public void setPlayed(int played) {
        this.played = played;
    }

    public int getWins() {
        return wins;
    }

    public void setWins(int wins) {
        this.wins = wins;
    }

    public int getWinRate() {
        return winRate;
    }

    public void setWinRate(int winRate) {
        this.winRate = winRate;
    }
}
