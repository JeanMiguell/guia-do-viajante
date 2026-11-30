package project.linhadotempo.dtos.questions;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class QuestionDTO {

    private UUID id;
    private String questionText;
    private String questionType;

    private List<AlternativeDTO> alternatives;
    private List<AssociationItemDTO> associations;
    private String hint;
    private boolean answered;
    private Boolean answeredCorrectly;

    // Preenchidos só para questões já respondidas na tentativa atual (revisão ao voltar).
    private UUID selectedAnswerId;
    private UUID correctAlternativeId;
    private String correctAnswerText;
    private String explanation;
}