package com.srh.management.service.impl;

import com.srh.management.entity.Player;
import com.srh.management.repository.PlayerRepository;
import com.srh.management.service.PlayerService;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Service
@SuppressWarnings("null")
public class PlayerServiceImpl implements PlayerService {

    private final PlayerRepository playerRepository;

    public PlayerServiceImpl(PlayerRepository playerRepository) {
        this.playerRepository = playerRepository;
    }

    @Override
    public List<Player> getAllPlayers() {
        return playerRepository.findAllWithTeam();
    }

    @Override
    public Player getPlayerById(Long id) {
        return playerRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Invalid player Id:" + id));
    }

    @Override
    @Transactional
    public Player savePlayer(Player player) {
        if (playerRepository.existsByJerseyNumber(player.getJerseyNumber())) {
            throw new IllegalArgumentException("Jersey number " + player.getJerseyNumber() + " is already taken.");
        }
        return playerRepository.save(player);
    }

    @Override
    @Transactional
    public Player updatePlayer(Long id, Player playerDetails) {
        Player existingPlayer = getPlayerById(id);
        
        if (playerRepository.existsByJerseyNumberAndIdNot(playerDetails.getJerseyNumber(), id)) {
            throw new IllegalArgumentException("Jersey number " + playerDetails.getJerseyNumber() + " is already taken.");
        }

        existingPlayer.setPlayerName(playerDetails.getPlayerName());
        existingPlayer.setRole(playerDetails.getRole());
        existingPlayer.setNationality(playerDetails.getNationality());
        existingPlayer.setJerseyNumber(playerDetails.getJerseyNumber());
        existingPlayer.setMatchesPlayed(playerDetails.getMatchesPlayed());
        existingPlayer.setAge(playerDetails.getAge());
        existingPlayer.setBattingStyle(playerDetails.getBattingStyle());
        existingPlayer.setBowlingStyle(playerDetails.getBowlingStyle());
        existingPlayer.setTeam(playerDetails.getTeam());

        return playerRepository.save(existingPlayer);
    }

    @Override
    @Transactional
    public void deletePlayer(Long id) {
        Player player = getPlayerById(id);
        playerRepository.delete(player);
    }

    @Override
    public List<Player> searchAndFilterPlayers(String name, String role) {
        boolean hasName = name != null && !name.trim().isEmpty();
        boolean hasRole = role != null && !role.trim().isEmpty();

        if (hasName && hasRole) {
            return playerRepository.searchAndFilter(name, role);
        } else if (hasName) {
            return playerRepository.searchByPlayerName(name);
        } else if (hasRole) {
            return playerRepository.filterByRole(role);
        } else {
            return getAllPlayers();
        }
    }

    @Override
    public boolean isJerseyNumberTaken(Integer jerseyNumber, Long currentId) {
        if (currentId == null) {
            return playerRepository.existsByJerseyNumber(jerseyNumber);
        }
        return playerRepository.existsByJerseyNumberAndIdNot(jerseyNumber, currentId);
    }
}
