package me.zzyrdcwh.hltv.vo;

/**
 * 战队统计概览 VO
 */
public class TeamStatsVO {

    /** 全部已结束系列赛胜率（0–100，大场），无数据时为 null */
    private Double recentWinRate;
    private int totalMatches;
    private int mapWins;
    /** 近期状态描述，如「3 连胜」「W W L」 */
    private String recentForm;

    public Double getRecentWinRate() {
        return recentWinRate;
    }

    public void setRecentWinRate(Double recentWinRate) {
        this.recentWinRate = recentWinRate;
    }

    public int getTotalMatches() {
        return totalMatches;
    }

    public void setTotalMatches(int totalMatches) {
        this.totalMatches = totalMatches;
    }

    public int getMapWins() {
        return mapWins;
    }

    public void setMapWins(int mapWins) {
        this.mapWins = mapWins;
    }

    public String getRecentForm() {
        return recentForm;
    }

    public void setRecentForm(String recentForm) {
        this.recentForm = recentForm;
    }
}
