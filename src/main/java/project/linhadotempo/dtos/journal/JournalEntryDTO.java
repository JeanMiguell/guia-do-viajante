package project.linhadotempo.dtos.journal;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.Instant;
import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class JournalEntryDTO {
    private UUID eventId;
    private String eventName;
    private String text;
    private Instant updatedAt;
}
