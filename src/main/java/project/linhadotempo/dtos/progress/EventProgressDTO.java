package project.linhadotempo.dtos.progress;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;
import java.util.UUID;

/** Progresso do aluno em um evento: unidades, exercícios e a avaliação final do evento. */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class EventProgressDTO {
    private UUID eventId;
    private String eventName;
    private String imageUrl;
    private int unitsCompleted;
    private int totalUnits;
    /** O evento tem avaliação final cadastrada. */
    private boolean hasAssessment;
    /** Resultado da avaliação final; null se o aluno ainda não fez. */
    private ActivityResultDetailDTO assessment;
    private List<UnitProgressDTO> units;
    /** Diário de bordo do aluno neste evento (null se não escreveu). */
    private String journalText;
    private java.time.Instant journalUpdatedAt;
}
