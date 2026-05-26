package me.zzyrdcwh.hltv.vo;

import me.zzyrdcwh.hltv.entity.Team;

/**
 * 战队列表展示 VO —— 包含排名信息
 */
public class TeamVO {

    private int tid;
    private String tname;
    private int point;
    private String logoUrl;
    private int rank;

    public TeamVO() {
    }

    public TeamVO(Team team, int rank) {
        this.tid = team.getTid();
        this.tname = team.getTname();
        this.point = team.getPoint();
        this.logoUrl = team.getLogoUrl();
        this.rank = rank;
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

    public int getPoint() {
        return point;
    }

    public void setPoint(int point) {
        this.point = point;
    }

    public String getLogoUrl() {
        return logoUrl;
    }

    public void setLogoUrl(String logoUrl) {
        this.logoUrl = logoUrl;
    }

    public int getRank() {
        return rank;
    }

    public void setRank(int rank) {
        this.rank = rank;
    }
}
