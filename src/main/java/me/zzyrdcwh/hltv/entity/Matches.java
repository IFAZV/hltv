package me.zzyrdcwh.hltv.entity;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Date;

public class Matches {
    private int matchId;
    private int tournamentId;
    private int tid1;
    private int tid2;
    private int team1Point;
    private int team2Point;
    private int winnerTid;
    private LocalDateTime matchTime;
    private int boN;
    private String matchStage;
    private int status;

    public int getMatchId() {
        return matchId;
    }

    public void setMatchId(int matchId) {
        this.matchId = matchId;
    }

    public int getTournamentId() {
        return tournamentId;
    }

    public void setTournamentId(int tournamentId) {
        this.tournamentId = tournamentId;
    }

    public int getTid1() {
        return tid1;
    }

    public void setTid1(int tid1) {
        this.tid1 = tid1;
    }

    public int getTid2() {
        return tid2;
    }

    public void setTid2(int tid2) {
        this.tid2 = tid2;
    }

    public int getTeam1Point() {
        return team1Point;
    }

    public void setTeam1Point(int team1Point) {
        this.team1Point = team1Point;
    }

    public int getTeam2Point() {
        return team2Point;
    }

    public void setTeam2Point(int team2Point) {
        this.team2Point = team2Point;
    }

    public int getWinnerTid() {
        return winnerTid;
    }

    public void setWinnerTid(int winnerTid) {
        this.winnerTid = winnerTid;
    }

    public LocalDateTime getMatchTime() {
        return matchTime;
    }

    public void setMatchTime(LocalDateTime matchTime) {
        this.matchTime = matchTime;
    }

    public int getBoN() {
        return boN;
    }

    public void setBoN(int boN) {
        this.boN = boN;
    }

    public String getMatchStage() {
        return matchStage;
    }

    public void setMatchStage(String matchStage) {
        this.matchStage = matchStage;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "Matches{" +
                "matchId=" + matchId +
                ", tournamentId=" + tournamentId +
                ", tid1=" + tid1 +
                ", tid2=" + tid2 +
                ", team1Point=" + team1Point +
                ", team2Point=" + team2Point +
                ", winnerTid=" + winnerTid +
                ", matchTime=" + matchTime +
                ", boN=" + boN +
                ", matchStage='" + matchStage + '\'' +
                ", status=" + status +
                '}';
    }
}
