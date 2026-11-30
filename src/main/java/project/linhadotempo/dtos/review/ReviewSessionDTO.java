package project.linhadotempo.dtos.review;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;

/** Uma rodada de revisão: até 5 questões e os totais. */
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class ReviewSessionDTO {
    private long pending;
    private long mastered;
    private List<ReviewQuestionDTO> questions;
}
