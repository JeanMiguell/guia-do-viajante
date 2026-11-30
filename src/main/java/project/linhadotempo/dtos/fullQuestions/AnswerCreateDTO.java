package project.linhadotempo.dtos.fullQuestions;

import lombok.Getter;
import lombok.Setter;

@Getter
@Setter
public class AnswerCreateDTO {

    private String text;

    private Boolean isCorrect;

    /** ORDER: lugar certo do bloco. DRAG_BLANKS: número da lacuna (null nos distratores). */
    private Integer position;
}