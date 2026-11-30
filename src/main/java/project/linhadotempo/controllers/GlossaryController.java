package project.linhadotempo.controllers;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.DeleteMapping;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.PutMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;
import project.linhadotempo.dtos.glossary.GlossaryTermDTO;
import project.linhadotempo.dtos.glossary.GlossaryTermRequestDTO;
import project.linhadotempo.services.GlossaryService;

import java.util.List;
import java.util.UUID;

@RestController
@RequiredArgsConstructor
@Tag(name = "Dicionário", description = "Dicionário do viajante de cada linha do tempo.")
public class GlossaryController {

    private final GlossaryService glossaryService;

    @GetMapping("/api/timelines/{timelineId}/glossary")
    @Operation(summary = "Palavras do dicionário da linha do tempo, em ordem alfabética.")
    public List<GlossaryTermDTO> list(@PathVariable UUID timelineId) {
        return glossaryService.list(timelineId);
    }

    @PostMapping("/api/timelines/{timelineId}/glossary")
    @ResponseStatus(HttpStatus.CREATED)
    @Operation(summary = "Adicionar palavra (só o criador da linha do tempo).")
    public GlossaryTermDTO create(@PathVariable UUID timelineId, @Valid @RequestBody GlossaryTermRequestDTO dto) {
        return glossaryService.create(timelineId, dto);
    }

    @PutMapping("/api/glossary/{termId}")
    @Operation(summary = "Editar palavra (só o criador da linha do tempo).")
    public GlossaryTermDTO update(@PathVariable UUID termId, @Valid @RequestBody GlossaryTermRequestDTO dto) {
        return glossaryService.update(termId, dto);
    }

    @DeleteMapping("/api/glossary/{termId}")
    @ResponseStatus(HttpStatus.NO_CONTENT)
    @Operation(summary = "Remover palavra (só o criador da linha do tempo).")
    public void delete(@PathVariable UUID termId) {
        glossaryService.delete(termId);
    }
}
