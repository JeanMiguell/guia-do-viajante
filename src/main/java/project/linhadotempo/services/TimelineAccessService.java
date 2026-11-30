package project.linhadotempo.services;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import project.linhadotempo.enums.TimelineVisibility;
import project.linhadotempo.exceptions.ResourceNotFoundException;
import project.linhadotempo.exceptions.UnauthorizedException;
import project.linhadotempo.models.Timeline;
import project.linhadotempo.models.User;
import project.linhadotempo.repositories.HistoryEventRepository;
import project.linhadotempo.repositories.TimelineRepository;

import java.util.UUID;

/** Quem pode ver e quem pode editar uma linha do tempo. */
@Service
@RequiredArgsConstructor
public class TimelineAccessService {

    private final TimelineRepository timelineRepository;
    private final HistoryEventRepository historyEventRepository;

    public Timeline find(UUID timelineId) {
        return timelineRepository.findById(timelineId)
                .orElseThrow(() -> new ResourceNotFoundException("Linha do tempo não encontrada."));
    }

    /** Dono, linha do tempo padrão ou pública, ou aluno com convite aceito. */
    public Timeline requireRead(UUID timelineId, User user) {
        Timeline timeline = find(timelineId);
        boolean allowed = timeline.getUser() == null
                || Boolean.TRUE.equals(timeline.getIsDefault())
                || timeline.getVisibility() == TimelineVisibility.PUBLIC
                || timeline.getUser().getId().equals(user.getId())
                || historyEventRepository.hasAcceptedInvite(user.getId(), timelineId);
        if (!allowed) {
            throw new UnauthorizedException("Você não tem acesso a esta linha do tempo.");
        }
        return timeline;
    }

    /** Só o professor que criou a linha do tempo. */
    public Timeline requireOwner(UUID timelineId, User user) {
        Timeline timeline = find(timelineId);
        if (timeline.getUser() == null || !timeline.getUser().getId().equals(user.getId())) {
            throw new UnauthorizedException("Somente o criador da linha do tempo pode fazer isso.");
        }
        return timeline;
    }
}
