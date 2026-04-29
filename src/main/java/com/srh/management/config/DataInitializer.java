package com.srh.management.config;

import com.srh.management.entity.Player;
import com.srh.management.entity.Team;
import com.srh.management.repository.PlayerRepository;
import com.srh.management.repository.TeamRepository;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

import java.util.Arrays;
import java.util.List;

@Component
@SuppressWarnings("null")
public class DataInitializer implements CommandLineRunner {

    private final TeamRepository teamRepository;
    private final PlayerRepository playerRepository;

    public DataInitializer(TeamRepository teamRepository, PlayerRepository playerRepository) {
        this.teamRepository = teamRepository;
        this.playerRepository = playerRepository;
    }

    @Override
    public void run(String... args) throws Exception {
        if (teamRepository.count() == 0) {
            // Create Team
            Team srh = new Team("Sunrisers Hyderabad", "Rajiv Gandhi International Cricket Stadium", "Pat Cummins", "Daniel Vettori");
            teamRepository.save(srh);

            // Create Players - Full 2026 SRH Squad
            List<Player> players = Arrays.asList(
                    // Captain
                    new Player("Pat Cummins", "Bowler", "Australia", 30, 137, 30, "Right-hand bat", "Right-arm fast", srh),
                    // Wicketkeepers
                    new Player("Heinrich Klaasen", "Wicket Keeper", "South Africa", 45, 140, 32, "Right-hand bat", "Right-arm offbreak", srh),
                    new Player("Ishan Kishan", "Wicket Keeper", "India", 23, 91, 25, "Left-hand bat", "None", srh),
                    new Player("Salil Arora", "Wicket Keeper", "India", 99, 5, 23, "Right-hand bat", "None", srh),
                    // Batters
                    new Player("Travis Head", "Batsman", "Australia", 62, 115, 30, "Left-hand bat", "Right-arm offbreak", srh),
                    new Player("Aniket Verma", "Batsman", "India", 7, 12, 22, "Right-hand bat", "Right-arm medium", srh),
                    new Player("Smaran Ravichandran", "Batsman", "India", 16, 8, 21, "Right-hand bat", "Right-arm offbreak", srh),
                    // All-rounders
                    new Player("Abhishek Sharma", "All-Rounder", "India", 4, 60, 23, "Left-hand bat", "Slow left-arm orthodox", srh),
                    new Player("Nitish Kumar Reddy", "All-Rounder", "India", 60, 10, 20, "Right-hand bat", "Right-arm medium-fast", srh),
                    new Player("Liam Livingstone", "All-Rounder", "England", 2, 70, 30, "Right-hand bat", "Right-arm legbreak", srh),
                    new Player("Kamindu Mendis", "All-Rounder", "Sri Lanka", 8, 20, 25, "Left-hand bat", "Slow left-arm orthodox", srh),
                    new Player("Harsh Dubey", "All-Rounder", "India", 18, 15, 23, "Right-hand bat", "Right-arm offbreak", srh),
                    new Player("Shivang Kumar", "All-Rounder", "India", 55, 5, 24, "Right-hand bat", "Right-arm medium", srh),
                    new Player("Amit Kumar", "All-Rounder", "India", 87, 3, 22, "Right-hand bat", "Right-arm medium", srh),
                    // Bowlers
                    new Player("Harshal Patel", "Bowler", "India", 36, 92, 33, "Right-hand bat", "Right-arm medium", srh),
                    new Player("Jaydev Unadkat", "Bowler", "India", 77, 94, 32, "Right-hand bat", "Left-arm fast-medium", srh),
                    new Player("Eshan Malinga", "Bowler", "Sri Lanka", 76, 10, 22, "Right-hand bat", "Right-arm fast", srh),
                    new Player("Sakib Hussain", "Bowler", "India", 43, 5, 21, "Right-hand bat", "Right-arm fast-medium", srh),
                    new Player("Praful Hinge", "Bowler", "India", 38, 4, 22, "Right-hand bat", "Right-arm medium", srh),
                    new Player("Gerald Coetzee", "Bowler", "South Africa", 81, 25, 23, "Right-hand bat", "Right-arm fast", srh),
                    new Player("Dilshan Madushanka", "Bowler", "Sri Lanka", 12, 20, 23, "Right-hand bat", "Left-arm fast-medium", srh),
                    new Player("Zeeshan Ansari", "Bowler", "India", 25, 10, 23, "Right-hand bat", "Slow left-arm orthodox", srh),
                    new Player("Shivam Mavi", "Bowler", "India", 26, 38, 26, "Right-hand bat", "Right-arm fast-medium", srh),
                    new Player("Krains Fuletra", "Bowler", "India", 33, 3, 21, "Right-hand bat", "Right-arm medium", srh),
                    new Player("Onkar Tarmale", "Bowler", "India", 58, 4, 22, "Right-hand bat", "Right-arm medium", srh)
            );
            playerRepository.saveAll(players);
        }
    }
}
