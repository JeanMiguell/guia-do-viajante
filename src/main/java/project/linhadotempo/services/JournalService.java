package project.linhadotempo.services;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import project.linhadotempo.dtos.journal.JournalEntryDTO;
import project.linhadotempo.exceptions.BadRequestException;
import project.linhadotempo.exceptions.ResourceNotFoundException;
import project.linhadotempo.models.HistoryEvent;
import project.linhadotempo.models.JournalEntry;
import project.linhadotempo.models.User;
import project.linhadotempo.repositories.HistoryEventRepository;
import project.linhadotempo.repositories.JournalEntryRepository;
import project.linhadotempo.utils.CurrentUserProvider;

import java.util.Comparator;
import java.util.List;
import java.util.UUID;

/** Diário de bordo: o que o aluno aprendeu em cada evento, com as palavras dele. */
@Service
@RequiredArgsConstructor
public class JournalService {

    // Texto com a marcação da formatação (o aluno vê no máximo 1000 caracteres; V44).
    static final int MAX_LENGTH = 3000;

    private final JournalEntryRepository repository;
    private final HistoryEventRepository historyEventRepository;
    private final TimelineAccessService timelineAccessService;
    private final CurrentUserProvider currentUserProvider;

    /** Entradas do aluno logado, na ordem da linha do tempo. */
    @Transactional(readOnly = true)
    public List<JournalEntryDTO> listMine(UUID timelineId) {
        User user = currentUserProvider.getAuthenticatedUser();
        timelineAccessService.requireRead(timelineId, user);
        return listFor(user.getId(), timelineId);
    }

    /** Usado também pelo painel do professor. */
    @Transactional(readOnly = true)
    public List<JournalEntryDTO> listFor(UUID userId, UUID timelineId) {
        return repository.findByUserIdAndHistoryEventTimelineId(userId, timelineId).stream()
                .sorted(Comparator.comparing(
                        (JournalEntry j) -> j.getHistoryEvent().getStartYear(),
                        Comparator.nullsLast(Comparator.naturalOrder())))
                .map(JournalService::toDTO)
                .toList();
    }

    @Transactional
    public JournalEntryDTO save(UUID eventId, String text) {
        User user = currentUserProvider.getAuthenticatedUser();
        HistoryEvent event = findEvent(eventId, user);

        String clean = text == null ? "" : text.trim();
        if (clean.isEmpty()) {
            throw new BadRequestException("Escreva alguma coisa no diário.");
        }
        if (clean.length() > MAX_LENGTH) {
            throw new BadRequestException("O texto pode ter no máximo " + MAX_LENGTH + " caracteres.");
        }

        JournalEntry entry = repository.findByUserIdAndHistoryEventId(user.getId(), eventId)
                .orElseGet(() -> {
                    JournalEntry novo = new JournalEntry();
                    novo.setUser(user);
                    novo.setHistoryEvent(event);
                    return novo;
                });
        entry.setText(clean);
        return toDTO(repository.save(entry));
    }

    @Transactional
    public void delete(UUID eventId) {
        User user = currentUserProvider.getAuthenticatedUser();
        repository.findByUserIdAndHistoryEventId(user.getId(), eventId)
                .ifPresent(repository::delete);
    }

    private HistoryEvent findEvent(UUID eventId, User user) {
        HistoryEvent event = historyEventRepository.findById(eventId)
                .orElseThrow(() -> new ResourceNotFoundException("Evento não encontrado."));
        timelineAccessService.requireRead(event.getTimeline().getId(), user);
        return event;
    }

    private static JournalEntryDTO toDTO(JournalEntry j) {
        return new JournalEntryDTO(
                j.getHistoryEvent().getId(),
                j.getHistoryEvent().getName(),
                j.getText(),
                j.getUpdatedDateAt()
        );
    }
}
