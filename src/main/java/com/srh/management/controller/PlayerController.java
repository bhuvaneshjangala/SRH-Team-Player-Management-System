package com.srh.management.controller;

import com.srh.management.entity.Player;
import com.srh.management.service.PlayerService;
import com.srh.management.service.TeamService;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/players")
public class PlayerController {

    private final PlayerService playerService;
    private final TeamService teamService;

    public PlayerController(PlayerService playerService, TeamService teamService) {
        this.playerService = playerService;
        this.teamService = teamService;
    }

    @GetMapping
    public String listPlayers(
            @RequestParam(required = false) String searchName,
            @RequestParam(required = false) String roleFilter,
            Model model) {
        
        model.addAttribute("players", playerService.searchAndFilterPlayers(searchName, roleFilter));
        model.addAttribute("searchName", searchName);
        model.addAttribute("roleFilter", roleFilter);
        return "players";
    }

    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("player", new Player());
        model.addAttribute("teams", teamService.getAllTeams());
        return "add-player";
    }

    @PostMapping("/add")
    public String savePlayer(
            @Valid @ModelAttribute("player") Player player,
            BindingResult result,
            Model model,
            RedirectAttributes redirectAttributes) {

        if (playerService.isJerseyNumberTaken(player.getJerseyNumber(), null)) {
            result.rejectValue("jerseyNumber", "error.player", "Jersey number is already taken");
        }

        if (result.hasErrors()) {
            model.addAttribute("teams", teamService.getAllTeams());
            return "add-player";
        }

        try {
            playerService.savePlayer(player);
            redirectAttributes.addFlashAttribute("successMessage", "Player added successfully!");
            return "redirect:/players";
        } catch (Exception e) {
            model.addAttribute("teams", teamService.getAllTeams());
            model.addAttribute("errorMessage", e.getMessage());
            return "add-player";
        }
    }

    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable("id") Long id, Model model) {
        Player player = playerService.getPlayerById(id);
        model.addAttribute("player", player);
        model.addAttribute("teams", teamService.getAllTeams());
        return "edit-player";
    }

    @PostMapping("/edit/{id}")
    public String updatePlayer(
            @PathVariable("id") Long id,
            @Valid @ModelAttribute("player") Player player,
            BindingResult result,
            Model model,
            RedirectAttributes redirectAttributes) {

        if (playerService.isJerseyNumberTaken(player.getJerseyNumber(), id)) {
            result.rejectValue("jerseyNumber", "error.player", "Jersey number is already taken by another player");
        }

        if (result.hasErrors()) {
            model.addAttribute("teams", teamService.getAllTeams());
            return "edit-player";
        }

        try {
            playerService.updatePlayer(id, player);
            redirectAttributes.addFlashAttribute("successMessage", "Player updated successfully!");
            return "redirect:/players";
        } catch (Exception e) {
            model.addAttribute("teams", teamService.getAllTeams());
            model.addAttribute("errorMessage", e.getMessage());
            return "edit-player";
        }
    }
}
