package me.zzyrdcwh.hltv.vo;

import me.zzyrdcwh.hltv.entity.Matches;
import me.zzyrdcwh.hltv.entity.Team;
import me.zzyrdcwh.hltv.entity.Tournament;

import java.time.LocalDateTime;

/**
 * 比赛列表展示 VO
 */
public class MatchesVO {

    private int matchId;
    private int tournamentId;
    private String tournamentName;
    private int tid1;
    private String team1Name;
    private String team1LogoUrl;
    private int tid2;
    private String team2Name;
    private String team2LogoUrl;
    private int team1Point;
    private int team2Point;
    private Integer winnerTid;
    private LocalDateTime matchTime;
    private int boN;
    private String matchStage;
    private int status;

    public MatchesVO() {
    }

    public MatchesVO(Matches match, Tournament tournament, Team team1, Team team2) {
        this.matchId = match.getMatchId();
        this.tournamentId = match.getTournamentId();
        this.tournamentName = tournament != null ? tournament.getTournamentName() : null;
        this.tid1 = match.getTid1();
        this.tid2 = match.getTid2();
        this.team1Point = match.getTeam1Point();
        this.team2Point = match.getTeam2Point();
        this.winnerTid = match.getWinnerTid() > 0 ? match.getWinnerTid() : null;
        this.matchTime = match.getMatchTime();
        this.boN = match.getBoN();
        this.matchStage = match.getMatchStage();
        this.status = match.getStatus();
        if (team1 != null) {
            this.team1Name = team1.getTname();
            this.team1LogoUrl = team1.getLogoUrl();
        }
        if (team2 != null) {
            this.team2Name = team2.getTname();
            this.team2LogoUrl = team2.getLogoUrl();
        }
    }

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

    public int getTid1() {
        return tid1;
    }

    public void setTid1(int tid1) {
        this.tid1 = tid1;
    }

    public String getTeam1Name() {
        return team1Name;
    }

    public void setTeam1Name(String team1Name) {
        this.team1Name = team1Name;
    }

    public String getTeam1LogoUrl() {
        return team1LogoUrl;
    }

    public void setTeam1LogoUrl(String team1LogoUrl) {
        this.team1LogoUrl = team1LogoUrl;
    }

    public int getTid2() {
        return tid2;
    }

    public void setTid2(int tid2) {
        this.tid2 = tid2;
    }

    public String getTeam2Name() {
        return team2Name;
    }

    public void setTeam2Name(String team2Name) {
        this.team2Name = team2Name;
    }

    public String getTeam2LogoUrl() {
        return team2LogoUrl;
    }

    public void setTeam2LogoUrl(String team2LogoUrl) {
        this.team2LogoUrl = team2LogoUrl;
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

    public Integer getWinnerTid() {
        return winnerTid;
    }

    public void setWinnerTid(Integer winnerTid) {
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
}
