package me.zzyrdcwh.hltv.entity;

public class Team {

    private int tid;
    private String tname;
    private int point;
    private String logoUrl;

    public String getLogoUrl() {
        return logoUrl;
    }

    public void setLogoUrl(String logoUrl) {
        this.logoUrl = logoUrl;
    }

    public int getPoint() {
        return point;
    }

    public void setPoint(int point) {
        this.point = point;
    }

    public String getTname() {
        return tname;
    }

    public void setTname(String tname) {
        this.tname = tname;
    }

    public int getTid() {
        return tid;
    }

    public void setTid(int tid) {
        this.tid = tid;
    }

    @Override
    public String toString() {
        return "Team{" +
                "tid=" + tid +
                ", tname='" + tname + '\'' +
                ", point=" + point +
                ", logoUrl='" + logoUrl + '\'' +
                '}';
    }
}


