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

            // Create Players
            List<Player> players = Arrays.asList(
                    new Player("Pat Cummins", "Bowler", "Australia", 30, 137, 30, "Right-hand bat", "Right-arm fast", srh),
                    new Player("Travis Head", "Batsman", "Australia", 62, 115, 30, "Left-hand bat", "Right-arm offbreak", srh),
                    new Player("Abhishek Sharma", "All-Rounder", "India", 4, 60, 23, "Left-hand bat", "Slow left-arm orthodox", srh),
                    new Player("Aiden Markram", "Batsman", "South Africa", 44, 130, 29, "Right-hand bat", "Right-arm offbreak", srh),
                    new Player("Heinrich Klaasen", "Wicket Keeper", "South Africa", 45, 140, 32, "Right-hand bat", "Right-arm offbreak", srh),
                    new Player("Nitish Kumar Reddy", "All-Rounder", "India", 60, 10, 20, "Right-hand bat", "Right-arm medium-fast", srh),
                    new Player("Shahbaz Ahmed", "All-Rounder", "India", 21, 50, 29, "Left-hand bat", "Slow left-arm orthodox", srh),
                    new Player("Abdul Samad", "Batsman", "India", 1, 50, 22, "Right-hand bat", "Right-arm legbreak", srh),
                    new Player("Bhuvneshwar Kumar", "Bowler", "India", 15, 160, 34, "Right-hand bat", "Right-arm medium-fast", srh),
                    new Player("T. Natarajan", "Bowler", "India", 44, 47, 33, "Left-hand bat", "Left-arm fast-medium", srh)
            );
            playerRepository.saveAll(players);
        }
    }
}
