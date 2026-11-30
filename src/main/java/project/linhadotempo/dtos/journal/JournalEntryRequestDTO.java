package project.linhadotempo.dtos.journal;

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
public class JournalEntryRequestDTO {

    @NotBlank(message = "Escreva alguma coisa no diário.")
    @Size(max = 3000, message = "O texto ficou grande demais.")
    private String text;
}
