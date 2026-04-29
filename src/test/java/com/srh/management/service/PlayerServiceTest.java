package com.srh.management.service;

import com.srh.management.entity.Player;
import com.srh.management.repository.PlayerRepository;
import com.srh.management.service.impl.PlayerServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@SuppressWarnings("null")
public class PlayerServiceTest {

    @Mock
    private PlayerRepository playerRepository;

    @InjectMocks
    private PlayerServiceImpl playerService;

    private Player player1;
    private Player player2;

    @BeforeEach
    void setUp() {
        player1 = new Player("Pat Cummins", "Bowler", "Australia", 30, 137, 30, "Right-hand bat", "Right-arm fast", null);
        player1.setId(1L);

        player2 = new Player("Travis Head", "Batsman", "Australia", 62, 115, 30, "Left-hand bat", "Right-arm offbreak", null);
        player2.setId(2L);
    }

    @Test
    void testGetAllPlayers() {
        when(playerRepository.findAllWithTeam()).thenReturn(Arrays.asList(player1, player2));

        List<Player> players = playerService.getAllPlayers();

        assertEquals(2, players.size());
        verify(playerRepository, times(1)).findAllWithTeam();
    }

    @Test
    void testSavePlayer() {
        when(playerRepository.existsByJerseyNumber(player1.getJerseyNumber())).thenReturn(false);
        when(playerRepository.save(any(Player.class))).thenReturn(player1);

        Player savedPlayer = playerService.savePlayer(player1);

        assertNotNull(savedPlayer);
        assertEquals("Pat Cummins", savedPlayer.getPlayerName());
        verify(playerRepository, times(1)).save(player1);
    }

    @Test
    void testSavePlayer_DuplicateJersey() {
        when(playerRepository.existsByJerseyNumber(player1.getJerseyNumber())).thenReturn(true);

        Exception exception = assertThrows(IllegalArgumentException.class, () -> {
            playerService.savePlayer(player1);
        });

        assertTrue(exception.getMessage().contains("is already taken"));
        verify(playerRepository, never()).save(any(Player.class));
    }

    @Test
    void testUpdatePlayer() {
        when(playerRepository.findById(1L)).thenReturn(Optional.of(player1));
        when(playerRepository.existsByJerseyNumberAndIdNot(30, 1L)).thenReturn(false);
        when(playerRepository.save(any(Player.class))).thenReturn(player1);

        Player updatedDetails = new Player("Pat Cummins Edited", "Bowler", "Australia", 30, 137, 30, "Right-hand bat", "Right-arm fast", null);
        
        Player updatedPlayer = playerService.updatePlayer(1L, updatedDetails);

        assertEquals("Pat Cummins Edited", updatedPlayer.getPlayerName());
        verify(playerRepository, times(1)).save(player1);
    }
}
