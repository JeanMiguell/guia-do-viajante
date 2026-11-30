package project.linhadotempo.dtos.glossary;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class GlossaryTermDTO {
    private UUID id;
    private String term;
    private String definition;
}
