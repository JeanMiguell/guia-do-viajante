package project.linhadotempo.dtos.review;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import project.linhadotempo.dtos.questions.AlternativeDTO;

import java.util.List;
import java.util.UUID;

/** Questão da revisão, sem a resposta certa. */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ReviewQuestionDTO {
    private UUID questionId;
    private String questionText;
    private String questionType;
    private List<AlternativeDTO> alternatives;
    private String hint;
    private String eventName;
    private String unitTitle;
    /** Acertos seguidos na revisão (com 2 a questão sai da lista). */
    private int correctStreak;
}
