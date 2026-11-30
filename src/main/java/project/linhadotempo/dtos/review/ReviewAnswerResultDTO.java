package project.linhadotempo.dtos.review;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ReviewAnswerResultDTO {
    private boolean correct;
    private UUID correctAlternativeId;
    private String correctAnswerText;
    private String explanation;
    private int correctStreak;
    /** Acertou duas vezes seguidas: saiu da revisão. */
    private boolean mastered;
}
