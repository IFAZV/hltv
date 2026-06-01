package me.zzyrdcwh.hltv.vo;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * 比赛详情展示 VO（含小局与选手数据）
 */
public class MatchDetailVO {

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
    private List<MatchMapVO> maps = new ArrayList<>();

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

    public List<MatchMapVO> getMaps() {
        return maps;
    }

    public void setMaps(List<MatchMapVO> maps) {
        this.maps = maps;
    }
}
