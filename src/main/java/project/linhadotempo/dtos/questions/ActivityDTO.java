package project.linhadotempo.dtos.questions;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.List;
import java.util.UUID;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
public class ActivityDTO {
    private UUID id;
    private String title;
    private String type;
    private String unitTitle;
    private String eventTitle;
    private Integer minimumScore;
    private List<QuestionDTO> questions;
    private boolean alreadyCompleted;
    private ActivityResultResponseDTO previousResult;
}
