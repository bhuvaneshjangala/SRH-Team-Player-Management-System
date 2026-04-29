package com.srh.management.service.impl;

import com.srh.management.entity.Team;
import com.srh.management.repository.TeamRepository;
import com.srh.management.service.TeamService;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
@SuppressWarnings("null")
public class TeamServiceImpl implements TeamService {

    private final TeamRepository teamRepository;

    public TeamServiceImpl(TeamRepository teamRepository) {
        this.teamRepository = teamRepository;
    }

    @Override
    public List<Team> getAllTeams() {
        return teamRepository.findAll();
    }

    @Override
    public Team getTeamById(Long id) {
        return teamRepository.findById(id).orElse(null);
    }

    @Override
    public Team getTeamByName(String name) {
        return teamRepository.findByTeamName(name).orElse(null);
    }
}
