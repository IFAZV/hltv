package me.zzyrdcwh.hltv.vo;

import me.zzyrdcwh.hltv.entity.Team;

/**
 * 战队详情展示 VO
 */
public class TeamDetailVO {

    private int tid;
    private String tname;
    private int point;
    private String logoUrl;

    public TeamDetailVO() {
    }

    public TeamDetailVO(Team team) {
        this.tid = team.getTid();
        this.tname = team.getTname();
        this.point = team.getPoint();
        this.logoUrl = team.getLogoUrl();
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
}
