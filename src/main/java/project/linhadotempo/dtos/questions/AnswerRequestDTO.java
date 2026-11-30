package project.linhadotempo.dtos.questions;

import lombok.*;

import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class AnswerRequestDTO {

    private UUID questionId;

    private UUID selectedAlternativeId;

    private String typedAnswer;

    /** ORDER: ids dos blocos na ordem escolhida. DRAG_BLANKS: id do bloco posto em cada lacuna, em ordem. */
    private java.util.List<UUID> orderedAnswerIds;
}
