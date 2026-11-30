package project.linhadotempo.dtos.progress;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;
import java.util.List;
import java.util.UUID;

/** Um exercício de fixação do aluno: quantas vezes fez e a nota de cada tentativa. */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ExerciseProgressDTO {
    private UUID activityId;
    private String title;
    private int totalQuestions;
    private int attempts;
    /** Notas em ordem cronológica (a primeira tentativa vem primeiro). */
    private List<Integer> scores;
    private Integer bestScore;
    private Integer lastScore;
    private LocalDateTime lastCompletedAt;
}
