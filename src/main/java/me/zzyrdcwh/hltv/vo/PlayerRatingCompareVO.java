package me.zzyrdcwh.hltv.vo;

/**
 * 选手 Rating 与战队均值对比 VO
 */
public class PlayerRatingCompareVO {

    private double playerRating;
    private double teamAvgRating;
    private int tid;
    private String tname;

    public double getPlayerRating() {
        return playerRating;
    }

    public void setPlayerRating(double playerRating) {
        this.playerRating = playerRating;
    }

    public double getTeamAvgRating() {
        return teamAvgRating;
    }

    public void setTeamAvgRating(double teamAvgRating) {
        this.teamAvgRating = teamAvgRating;
    }

    public int getTid() {
        return tid;
    }

    public void setTid(int tid) {
        this.tid = tid;
    }

    public String getTname() {
        return tname;
    }

    public void setTname(String tname) {
        this.tname = tname;
    }
}
