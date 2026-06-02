package me.zzyrdcwh.hltv.vo;

import me.zzyrdcwh.hltv.entity.Player;
import me.zzyrdcwh.hltv.entity.Team;

/**
 * 选手详情展示 VO（基础信息；Rating 对比与近期小局见独立接口）
 */
public class PlayerDetailVO {

    private int pid;
    private String pname;
    private String country;
    private String photoUrl;
    private double playerRating;
    private int tid;
    private String tname;
    private String logoUrl;
    private int rank;

    public PlayerDetailVO() {
    }

    public PlayerDetailVO(Player player, Team team, int rank) {
        this.pid = player.getPid();
        this.pname = player.getPname();
        this.country = player.getCountry();
        this.photoUrl = player.getPhotoUrl();
        this.playerRating = player.getPlayerRating();
        this.tid = player.getTid();
        this.rank = rank;
        if (team != null) {
            this.tname = team.getTname();
            this.logoUrl = team.getLogoUrl();
        }
    }

    public int getPid() {
        return pid;
    }

    public void setPid(int pid) {
        this.pid = pid;
    }

    public String getPname() {
        return pname;
    }

    public void setPname(String pname) {
        this.pname = pname;
    }

    public String getCountry() {
        return country;
    }

    public void setCountry(String country) {
        this.country = country;
    }

    public String getPhotoUrl() {
        return photoUrl;
    }

    public void setPhotoUrl(String photoUrl) {
        this.photoUrl = photoUrl;
    }

    public double getPlayerRating() {
        return playerRating;
    }

    public void setPlayerRating(double playerRating) {
        this.playerRating = playerRating;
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
