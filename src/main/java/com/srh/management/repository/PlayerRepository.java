package com.srh.management.repository;

import com.srh.management.entity.Player;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface PlayerRepository extends JpaRepository<Player, Long> {

    // Custom JPA INNER JOIN query
    @Query("SELECT p FROM Player p JOIN FETCH p.team t")
    List<Player> findAllWithTeam();

    @Query("SELECT p FROM Player p JOIN FETCH p.team t WHERE LOWER(p.playerName) LIKE LOWER(CONCAT('%', :name, '%'))")
    List<Player> searchByPlayerName(@Param("name") String name);

    @Query("SELECT p FROM Player p JOIN FETCH p.team t WHERE p.role = :role")
    List<Player> filterByRole(@Param("role") String role);

    @Query("SELECT p FROM Player p JOIN FETCH p.team t WHERE LOWER(p.playerName) LIKE LOWER(CONCAT('%', :name, '%')) AND p.role = :role")
    List<Player> searchAndFilter(@Param("name") String name, @Param("role") String role);

    boolean existsByJerseyNumber(Integer jerseyNumber);
    
    boolean existsByJerseyNumberAndIdNot(Integer jerseyNumber, Long id);
}
