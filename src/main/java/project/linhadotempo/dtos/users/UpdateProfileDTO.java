package project.linhadotempo.dtos.users;

import jakarta.validation.constraints.Size;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

/**
 * Atualização do próprio perfil. Campos ausentes (null) não mudam.
 * avatar vazio ("") remove a foto.
 */
@Getter
@Setter
@NoArgsConstructor
public class UpdateProfileDTO {

    @Size(min = 2, max = 100, message = "O nome deve ter entre 2 e 100 caracteres")
    private String name;

    @Size(max = 500, message = "Endereço da foto muito longo")
    private String avatar;
}
