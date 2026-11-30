package project.linhadotempo.dtos.glossary;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Size;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class GlossaryTermRequestDTO {

    @NotBlank(message = "Informe a palavra.")
    @Size(max = 100, message = "A palavra pode ter no máximo 100 caracteres.")
    private String term;

    @NotBlank(message = "Informe o significado.")
    @Size(max = 500, message = "O significado pode ter no máximo 500 caracteres.")
    private String definition;
}
