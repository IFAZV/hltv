package me.zzyrdcwh.hltv.entity;

public class Player {
    private int pid;
    private String pname;
    private String country;
    private String photoUrl;
    private double playerRating;
    private int tid;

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

    @Override
    public String toString() {
        return "Player{" +
                "pid=" + pid +
                ", pname='" + pname + '\'' +
                ", country='" + country + '\'' +
                ", photoUrl='" + photoUrl + '\'' +
                ", playerRating=" + playerRating +
                ", tid=" + tid +
                '}';
    }
}
