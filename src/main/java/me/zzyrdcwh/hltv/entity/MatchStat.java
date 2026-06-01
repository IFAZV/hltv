package me.zzyrdcwh.hltv.entity;

public class MatchStat  {
    private int statId;
    private String mapName;
    private int team1Round;
    private int team2Round;
    private Integer winningTid;
    private int matchId;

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

    public int getMatchId() {
        return matchId;
    }

    public void setMatchId(int matchId) {
        this.matchId = matchId;
    }

    @Override
    public String toString() {
        return "MatchStat{" +
                "statId=" + statId +
                ", mapName='" + mapName + '\'' +
                ", team1Round=" + team1Round +
                ", team2Round=" + team2Round +
                ", winningTid='" + winningTid + '\'' +
                ", matchId=" + matchId +
                '}';
    }
}
