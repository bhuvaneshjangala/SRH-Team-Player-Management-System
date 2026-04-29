package com.srh.management.repository;

import com.srh.management.entity.Player;
import com.srh.management.entity.Team;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.boot.test.autoconfigure.orm.jpa.TestEntityManager;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
public class PlayerRepositoryTest {

    @Autowired
    private TestEntityManager entityManager;

    @Autowired
    private PlayerRepository playerRepository;

    @Test
    public void testFindAllWithTeam() {
        Team team = new Team("Test Team", "Test Ground", "Test Captain", "Test Coach");
        entityManager.persist(team);

        Player p1 = new Player("Player 1", "Batsman", "IND", 10, 5, 20, "Right", "Right", team);
        Player p2 = new Player("Player 2", "Bowler", "AUS", 20, 10, 25, "Left", "Left", team);
        entityManager.persist(p1);
        entityManager.persist(p2);
        entityManager.flush();

        List<Player> players = playerRepository.findAllWithTeam();

        assertThat(players).hasSize(2);
        assertThat(players.get(0).getTeam().getTeamName()).isEqualTo("Test Team");
    }

    @Test
    public void testSearchByPlayerName() {
        Team team = new Team("Test Team", "Test Ground", "Test Captain", "Test Coach");
        entityManager.persist(team);

        Player p1 = new Player("David Warner", "Batsman", "AUS", 31, 100, 35, "Left", "Right", team);
        Player p2 = new Player("Kane Williamson", "Batsman", "NZ", 22, 80, 33, "Right", "Right", team);
        entityManager.persist(p1);
        entityManager.persist(p2);
        entityManager.flush();

        List<Player> found = playerRepository.searchByPlayerName("warner");

        assertThat(found).hasSize(1);
        assertThat(found.get(0).getPlayerName()).isEqualTo("David Warner");
    }
}
