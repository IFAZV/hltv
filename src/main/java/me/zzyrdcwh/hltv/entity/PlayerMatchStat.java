package me.zzyrdcwh.hltv.entity;

public class PlayerMatchStat {

    private int playerMatchStatId;
    private int matchId;
    private int statId;
    private int pid;
    private double kd;
    private int mks;
    private int kast;
    private int oneVsXx;
    private int kill;
    private int headshot;
    private int assist;
    private int death;
    private double adr;
    private double swing;
    private double rating;

    public int getPlayerMatchStatId() {
        return playerMatchStatId;
    }

    public void setPlayerMatchStatId(int playerMatchStatId) {
        this.playerMatchStatId = playerMatchStatId;
    }

    public int getMatchId() {
        return matchId;
    }

    public void setMatchId(int matchId) {
        this.matchId = matchId;
    }

    public int getStatId() {
        return statId;
    }

    public void setStatId(int statId) {
        this.statId = statId;
    }

    public int getPid() {
        return pid;
    }

    public void setPid(int pid) {
        this.pid = pid;
    }

    public double getKd() {
        return kd;
    }

    public void setKd(double kd) {
        this.kd = kd;
    }

    public int getMks() {
        return mks;
    }

    public void setMks(int mks) {
        this.mks = mks;
    }

    public int getKast() {
        return kast;
    }

    public void setKast(int kast) {
        this.kast = kast;
    }

    public int getOneVsXx() {
        return oneVsXx;
    }

    public void setOneVsXx(int oneVsXx) {
        this.oneVsXx = oneVsXx;
    }

    public int getKill() {
        return kill;
    }

    public void setKill(int kill) {
        this.kill = kill;
    }

    public int getHeadshot() {
        return headshot;
    }

    public void setHeadshot(int headshot) {
        this.headshot = headshot;
    }

    public int getAssist() {
        return assist;
    }

    public void setAssist(int assist) {
        this.assist = assist;
    }

    public int getDeath() {
        return death;
    }

    public void setDeath(int death) {
        this.death = death;
    }

    public double getAdr() {
        return adr;
    }

    public void setAdr(double adr) {
        this.adr = adr;
    }

    public double getSwing() {
        return swing;
    }

    public void setSwing(double swing) {
        this.swing = swing;
    }

    public double getRating() {
        return rating;
    }

    public void setRating(double rating) {
        this.rating = rating;
    }

    @Override
    public String toString() {
        return "PlayerMatchStat{" +
                "playerMatchStatId=" + playerMatchStatId +
                ", matchId=" + matchId +
                ", statId=" + statId +
                ", pid=" + pid +
                ", kd=" + kd +
                ", mks=" + mks +
                ", kast=" + kast +
                ", oneVsXx=" + oneVsXx +
                ", kill=" + kill +
                ", headshot=" + headshot +
                ", assist=" + assist +
                ", death=" + death +
                ", adr=" + adr +
                ", swing=" + swing +
                ", rating=" + rating +
                '}';
    }
}
