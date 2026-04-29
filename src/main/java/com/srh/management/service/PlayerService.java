package com.srh.management.service;

import com.srh.management.entity.Player;
import java.util.List;

public interface PlayerService {
    List<Player> getAllPlayers();
    Player getPlayerById(Long id);
    Player savePlayer(Player player);
    Player updatePlayer(Long id, Player playerDetails);
    void deletePlayer(Long id);
    List<Player> searchAndFilterPlayers(String name, String role);
    boolean isJerseyNumberTaken(Integer jerseyNumber, Long currentId);
}
