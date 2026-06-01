package me.zzyrdcwh.hltv.entity;

public class PlayerMatchStat {

    private int playerMatchStatId;
    private int matchId;
    private int statId;
    private int pid;
    private int kill;
    private int death;
    private int kast;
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

    public int getKill() {
        return kill;
    }

    public void setKill(int kill) {
        this.kill = kill;
    }

    public int getDeath() {
        return death;
    }

    public void setDeath(int death) {
        this.death = death;
    }

    public int getKast() {
        return kast;
    }

    public void setKast(int kast) {
        this.kast = kast;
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
                ", kill=" + kill +
                ", death=" + death +
                ", kast=" + kast +
                ", adr=" + adr +
                ", swing=" + swing +
                ", rating=" + rating +
                '}';
    }
}
