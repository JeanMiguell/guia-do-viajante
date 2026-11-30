package project.linhadotempo.controllers;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;
import project.linhadotempo.dtos.journal.JournalEntryDTO;
import project.linhadotempo.dtos.journal.JournalEntryRequestDTO;
import project.linhadotempo.services.JournalService;

import java.util.List;
import java.util.UUID;

@RestController
@RequestMapping("/api/journal")
@RequiredArgsConstructor
@Tag(name = "Diário de bordo", description = "O que o aluno escreveu sobre cada evento.")
public class JournalController {

    private final JournalService journalService;

    @GetMapping("/timeline/{timelineId}")
    @Operation(summary = "Diário do aluno logado nesta linha do tempo.")
    public List<JournalEntryDTO> listMine(@PathVariable UUID timelineId) {
        return journalService.listMine(timelineId);
    }

    @PutMapping("/events/{eventId}")
    @Operation(summary = "Escrever ou atualizar o diário de um evento.")
    public JournalEntryDTO save(@PathVariable UUID eventId, @Valid @RequestBody JournalEntryRequestDTO dto) {
        return journalService.save(eventId, dto.getText());
    }

    @DeleteMapping("/events/{eventId}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @Operation(summary = "Apagar o diário de um evento.")
    public void delete(@PathVariable UUID eventId) {
        journalService.delete(eventId);
    }
}
