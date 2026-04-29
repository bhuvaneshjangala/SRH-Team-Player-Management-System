package com.srh.management.service;

import com.srh.management.entity.Team;
import java.util.List;

public interface TeamService {
    List<Team> getAllTeams();
    Team getTeamById(Long id);
    Team getTeamByName(String name);
}
