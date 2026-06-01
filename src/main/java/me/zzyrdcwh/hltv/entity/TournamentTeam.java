package me.zzyrdcwh.hltv.entity;

public class TournamentTeam {
    private int tid;
    private int tournamentId;
    private int status;
    private String placement;
    private String entryStage;

    public int getTid() {
        return tid;
    }

    public void setTid(int tid) {
        this.tid = tid;
    }

    public int getTournamentId() {
        return tournamentId;
    }

    public void setTournamentId(int tournamentId) {
        this.tournamentId = tournamentId;
    }

    public int getStatus() {
        return status;
    }

    public void setStatus(int status) {
        this.status = status;
    }

    public String getPlacement() {
        return placement;
    }

    public void setPlacement(String placement) {
        this.placement = placement;
    }

    public String getEntryStage() {
        return entryStage;
    }

    public void setEntryStage(String entryStage) {
        this.entryStage = entryStage;
    }

    @Override
    public String toString() {
        return "TournamentTeam{" +
                "tid=" + tid +
                ", tournamentId=" + tournamentId +
                ", status=" + status +
                ", placement='" + placement + '\'' +
                ", entryStage='" + entryStage + '\'' +
                '}';
    }
}
