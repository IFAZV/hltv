package me.zzyrdcwh.hltv;

import me.zzyrdcwh.hltv.dao.*;
import me.zzyrdcwh.hltv.entity.*;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.context.SpringBootTest;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.List;

@SpringBootTest
class MapperTests {

    @Autowired
    private TeamMapper teamMapper;

    @Autowired
    private PlayerMapper playerMapper;

    @Autowired
    private MatchesMapper matchesMapper;

    @Autowired
    private TournamentMapper tournamentMapper;
    @Autowired
    private TournamentTeamMapper tournamentTeamMapper;

    @Test
    public void testInsertTeam() {
        Team team = new Team();
        team.setTname("Vitality");
        team.setPoint(100);

        teamMapper.insertTeam(team);
    }

    @Test
    public void testSelectTeam() {
        Team team1 = teamMapper.selectTeamByTid(1);
        System.out.println("SelectByTid: ");
        System.out.println(team1);

        Team team2 = teamMapper.selectTeamByTname("FaZe");
        System.out.println("SelectByTname: ");
        System.out.println(team2);
    }

    @Test
    public void testUpdateTeam() {
        Team team = teamMapper.selectTeamByTid(1);
        int point = 25;
        teamMapper.updatePointByTid(1,team.getPoint() + point);
        team = teamMapper.selectTeamByTid(1);
        System.out.println(team);

    }

    @Test
    public void testInsertPlayer() {
        Player player = new Player();
        player.setPname("Twistzz");
        player.setCountry("Canada");
        player.setPlayerRating(1.23);
        player.setTid(1);

        playerMapper.insertPlayer(player);
    }

    @Test
    public void testSelectPlayer() {
        Player player1 = playerMapper.selectPlayerByPid(1);
        System.out.println("SelectByPid: ");
        System.out.println(player1);

        Player player2 = playerMapper.selectPlayerByPname("Twistzz");
        System.out.println("SelectByTname: ");
        System.out.println(player2);
    }

    @Test
    public void testUpdatePlayer() {
        Player player = playerMapper.selectPlayerByPname("Twistzz");
        int tid = 2;
        playerMapper.updateTidByPname("Twistzz",tid);
        player = playerMapper.selectPlayerByPname("Twistzz");
        System.out.println(player);

        double playerRating = 1.33;
        playerMapper.updatePlayerRatingByPname("Twistzz",playerRating);
        player = playerMapper.selectPlayerByPname("Twistzz");
        System.out.println(player);

    }

    @Test
    public void testInsertTournament() {
        Tournament tournament = new Tournament();
        tournament.setTournamentName("StarLadder Budapest Major 2025 matches");
        tournament.setStartTime(LocalDate.of(2025,12,4));
        tournament.setEndTime(LocalDate.of(2025,12,14));
        tournament.setTeamNum(16);
        tournament.setLocation("Budapest, Hungary");
        tournament.setSeries("Major");
        tournament.setType("Ranked");
        tournament.setStatus(2);

        tournamentMapper.insertTournament(tournament);
    }

    @Test
    public void testSelectTournament() {
        Tournament tournament = tournamentMapper.selectTournamentByTournamentId(1);
        System.out.println("SelectByTournamentId: ");
        System.out.println(tournament);


        List<Tournament> list = tournamentMapper.selectTournamentByTournamentSeries("Major",0,10);
        System.out.println("SelectByTournamentSeries: ");
        for (Tournament tour : list) {
            System.out.println(tour);
        }
    }

    @Test
    public void testUpdateTournament() {
        Tournament tournament;
        tournamentMapper.updateStatusByTournamentId(1,2);
        tournament = tournamentMapper.selectTournamentByTournamentId(1);
        System.out.println(tournament);

        tournamentMapper.updateEndTimeByTournamentId(1,LocalDate.of(2025,12,20));
        tournament = tournamentMapper.selectTournamentByTournamentId(1);
        System.out.println(tournament);
    }

    @Test
    public void testInsertTournamentTeam() {
        TournamentTeam tournamentTeam = new TournamentTeam();
        tournamentTeam.setTournamentId(1);
        tournamentTeam.setTid(2);
        tournamentTeam.setStatus(1);
        tournamentTeam.setPlacement("1st");

        tournamentTeamMapper.insertTournamentTeam(tournamentTeam);
    }

    @Test
    public void testSelectTournamentTeam() {
        TournamentTeam tournamentTeam = tournamentTeamMapper.selectTournamentTeamByTidAndTournamentId(2,1);
        System.out.println("SelectTournamentTeamByTournamentIdAndTid: ");
        System.out.println(tournamentTeam);


        List<TournamentTeam> list1 = tournamentTeamMapper.selectTournamentTeamByTid(2,0,1);
        System.out.println("SelectTournamentTeamByTId: ");
        for (TournamentTeam tourT : list1) {
            System.out.println(tourT);
        }

        List<TournamentTeam> list2 = tournamentTeamMapper.selectTournamentTeamByTournamentId(1,0,1);
        System.out.println("SelectTournamentTeamByTournamentId: ");
        for (TournamentTeam tourT : list2) {
            System.out.println(tourT);
        }
    }

    @Test
    public void testUpdateTournamentTeam() {
        TournamentTeam tournamentTeam;
        tournamentTeamMapper.updateTournamentTeamPlacementByTidAndTournamentId(2,1,"2nd");
        tournamentTeam = tournamentTeamMapper.selectTournamentTeamByTidAndTournamentId(2,1);
        System.out.println(tournamentTeam);

        tournamentTeamMapper.updateTournamentTeamStatusByTidAndTournamentId(2,1,1);
        tournamentTeam = tournamentTeamMapper.selectTournamentTeamByTidAndTournamentId(2,1);
        System.out.println(tournamentTeam);
    }

    @Test
    public void testInsertMatches() {
        Matches matches = new Matches();
        matches.setTournamentId(1);
        matches.setTid1(1);
        matches.setTid2(2);
        matches.setTeam1Point(1);
        matches.setTeam2Point(3);
        matches.setWinnerTid(2);
        matches.setMatchTime(LocalDateTime.of(2025,12,14,1,30));
        matches.setBoN(5);
        matches.setMatchStage("final");
        matches.setStatus(2);

        matchesMapper.insertMatch(matches);
    }

    @Test
    public void testSelectMatches() {
        Matches matches = matchesMapper.selectMatchByMatchId(1);
        System.out.println("SelectMatchByMatchId: ");
        System.out.println(matches);
    }

    @Test
    public void testUpdateMatches() {
        Matches matches;
        matchesMapper.updateTeam1PointByMatchId(1,3);
    }


}
