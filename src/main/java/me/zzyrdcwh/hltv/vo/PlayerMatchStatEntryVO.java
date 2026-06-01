package me.zzyrdcwh.hltv.vo;

import me.zzyrdcwh.hltv.entity.Player;
import me.zzyrdcwh.hltv.entity.PlayerMatchStat;

/**
 * 小局选手数据展示 VO
 */
public class PlayerMatchStatEntryVO {

    private int playerMatchStatId;
    private int statId;
    private int pid;
    private String pname;
    private int tid;
    private String tname;
    private int kill;
    private int death;
    private int kast;
    private double adr;
    private double swing;
    private double rating;

    public PlayerMatchStatEntryVO() {
    }

    public PlayerMatchStatEntryVO(PlayerMatchStat stat, Player player, String teamName) {
        this.playerMatchStatId = stat.getPlayerMatchStatId();
        this.statId = stat.getStatId();
        this.pid = stat.getPid();
        this.kill = stat.getKill();
        this.death = stat.getDeath();
        this.kast = stat.getKast();
        this.adr = stat.getAdr();
        this.swing = stat.getSwing();
        this.rating = stat.getRating();
        if (player != null) {
            this.pname = player.getPname();
            this.tid = player.getTid();
        }
        this.tname = teamName;
    }

    public int getPlayerMatchStatId() {
        return playerMatchStatId;
    }

    public void setPlayerMatchStatId(int playerMatchStatId) {
        this.playerMatchStatId = playerMatchStatId;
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

    public String getPname() {
        return pname;
    }

    public void setPname(String pname) {
        this.pname = pname;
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
}
