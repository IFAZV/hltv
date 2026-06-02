package me.zzyrdcwh.hltv.vo;

import java.time.LocalDateTime;

/**
 * 战队视角的比赛记录 VO
 */
public class TeamMatchEntryVO {

    private int matchId;
    private int tournamentId;
    private String tournamentName;
    private int opponentTid;
    private String opponentName;
    private String opponentLogoUrl;
    private int teamScore;
    private int opponentScore;
    /** win / loss / pending */
    private String result;
    private LocalDateTime matchTime;
    private String matchStage;
    private int boN;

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

    public String getTournamentName() {
        return tournamentName;
    }

    public void setTournamentName(String tournamentName) {
        this.tournamentName = tournamentName;
    }

    public int getOpponentTid() {
        return opponentTid;
    }

    public void setOpponentTid(int opponentTid) {
        this.opponentTid = opponentTid;
    }

    public String getOpponentName() {
        return opponentName;
    }

    public void setOpponentName(String opponentName) {
        this.opponentName = opponentName;
    }

    public String getOpponentLogoUrl() {
        return opponentLogoUrl;
    }

    public void setOpponentLogoUrl(String opponentLogoUrl) {
        this.opponentLogoUrl = opponentLogoUrl;
    }

    public int getTeamScore() {
        return teamScore;
    }

    public void setTeamScore(int teamScore) {
        this.teamScore = teamScore;
    }

    public int getOpponentScore() {
        return opponentScore;
    }

    public void setOpponentScore(int opponentScore) {
        this.opponentScore = opponentScore;
    }

    public String getResult() {
        return result;
    }

    public void setResult(String result) {
        this.result = result;
    }

    public LocalDateTime getMatchTime() {
        return matchTime;
    }

    public void setMatchTime(LocalDateTime matchTime) {
        this.matchTime = matchTime;
    }

    public String getMatchStage() {
        return matchStage;
    }

    public void setMatchStage(String matchStage) {
        this.matchStage = matchStage;
    }

    public int getBoN() {
        return boN;
    }

    public void setBoN(int boN) {
        this.boN = boN;
    }
}
