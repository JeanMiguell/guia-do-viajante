package project.linhadotempo.dtos.events;

import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDate;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
public class HistoryEventDTO {

    private UUID id;

    private UUID userId;

    private String name;

    private String description;

    private LocalDate startYear;

    private LocalDate endYear;

    private String periodDescription;

    private String eventType;

    private String introText;

    private String bnccSkills;

    private Boolean unlocked;

    private Boolean completed;

    private String imageUrl;
}
