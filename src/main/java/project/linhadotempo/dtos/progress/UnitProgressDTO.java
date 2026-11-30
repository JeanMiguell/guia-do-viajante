package project.linhadotempo.dtos.progress;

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
public class UnitProgressDTO {
    private UUID unitId;
    private String unitTitle;
    /** PENDING, IN_PROGRESS ou COMPLETED. */
    private String status;
    private List<ExerciseProgressDTO> exercises;
}
