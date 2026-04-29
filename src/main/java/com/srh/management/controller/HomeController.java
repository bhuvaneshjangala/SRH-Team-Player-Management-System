package com.srh.management.controller;

import com.srh.management.entity.Team;
import com.srh.management.service.PlayerService;
import com.srh.management.service.TeamService;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    private final TeamService teamService;
    private final PlayerService playerService;

    public HomeController(TeamService teamService, PlayerService playerService) {
        this.teamService = teamService;
        this.playerService = playerService;
    }

    @GetMapping("/")
    public String dashboard(Model model) {
        Team srh = teamService.getTeamByName("Sunrisers Hyderabad");
        int totalPlayers = playerService.getAllPlayers().size();

        model.addAttribute("team", srh);
        model.addAttribute("totalPlayers", totalPlayers);

        return "index";
    }
}
