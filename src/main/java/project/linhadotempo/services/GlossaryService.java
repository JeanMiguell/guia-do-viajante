package project.linhadotempo.services;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import project.linhadotempo.dtos.glossary.GlossaryTermDTO;
import project.linhadotempo.dtos.glossary.GlossaryTermRequestDTO;
import project.linhadotempo.exceptions.ConflictException;
import project.linhadotempo.exceptions.ResourceNotFoundException;
import project.linhadotempo.models.GlossaryTerm;
import project.linhadotempo.models.Timeline;
import project.linhadotempo.models.User;
import project.linhadotempo.repositories.GlossaryTermRepository;
import project.linhadotempo.utils.CurrentUserProvider;

import java.text.Collator;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;
import java.util.UUID;

/** Dicionário do viajante: palavras difíceis de cada linha do tempo. */
@Service
@RequiredArgsConstructor
public class GlossaryService {

    private static final String DUPLICATE = "Essa palavra já está no dicionário.";

    private final GlossaryTermRepository repository;
    private final TimelineAccessService timelineAccessService;
    private final CurrentUserProvider currentUserProvider;

    @Transactional(readOnly = true)
    public List<GlossaryTermDTO> list(UUID timelineId) {
        timelineAccessService.requireRead(timelineId, currentUserProvider.getAuthenticatedUser());

        // Ordem alfabética do português (acentos não jogam a palavra para o fim).
        Collator collator = Collator.getInstance(Locale.forLanguageTag("pt-BR"));
        collator.setStrength(Collator.PRIMARY);

        return repository.findByTimelineId(timelineId).stream()
                .sorted(Comparator.comparing(GlossaryTerm::getTerm, collator))
                .map(this::toDTO)
                .toList();
    }

    @Transactional
    public GlossaryTermDTO create(UUID timelineId, GlossaryTermRequestDTO dto) {
        User user = currentUserProvider.getAuthenticatedUser();
        Timeline timeline = timelineAccessService.requireOwner(timelineId, user);

        String term = dto.getTerm().trim();
        if (repository.existsByTimelineIdAndTermIgnoreCase(timelineId, term)) {
            throw new ConflictException(DUPLICATE);
        }

        GlossaryTerm entity = new GlossaryTerm();
        entity.setTimeline(timeline);
        entity.setTerm(term);
        entity.setDefinition(dto.getDefinition().trim());
        return toDTO(repository.save(entity));
    }

    @Transactional
    public GlossaryTermDTO update(UUID termId, GlossaryTermRequestDTO dto) {
        GlossaryTerm entity = findOwned(termId);

        String term = dto.getTerm().trim();
        UUID timelineId = entity.getTimeline().getId();
        if (repository.existsByTimelineIdAndTermIgnoreCaseAndIdNot(timelineId, term, termId)) {
            throw new ConflictException(DUPLICATE);
        }

        entity.setTerm(term);
        entity.setDefinition(dto.getDefinition().trim());
        return toDTO(repository.save(entity));
    }

    @Transactional
    public void delete(UUID termId) {
        repository.delete(findOwned(termId));
    }

    private GlossaryTerm findOwned(UUID termId) {
        GlossaryTerm entity = repository.findById(termId)
                .orElseThrow(() -> new ResourceNotFoundException("Palavra não encontrada."));
        timelineAccessService.requireOwner(entity.getTimeline().getId(), currentUserProvider.getAuthenticatedUser());
        return entity;
    }

    private GlossaryTermDTO toDTO(GlossaryTerm t) {
        return new GlossaryTermDTO(t.getId(), t.getTerm(), t.getDefinition());
    }
}
