package project.linhadotempo.services;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.mockito.junit.jupiter.MockitoSettings;
import org.mockito.quality.Strictness;
import project.linhadotempo.dtos.users.UpdateProfileDTO;
import project.linhadotempo.dtos.users.UserDTO;
import project.linhadotempo.exceptions.BadRequestException;
import project.linhadotempo.mappers.UserMapper;
import project.linhadotempo.models.User;
import project.linhadotempo.projections.UserProjection;
import project.linhadotempo.repositories.UserRepository;
import project.linhadotempo.utils.CurrentUserProvider;

import java.util.Optional;
import java.util.UUID;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyString;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

/** Troca de nome e foto do próprio perfil (PATCH /api/users/me). */
@ExtendWith(MockitoExtension.class)
@MockitoSettings(strictness = Strictness.LENIENT)
class UserServiceUpdateProfileTest {

    @Mock UserRepository userRepository;
    @Mock CurrentUserProvider currentUserProvider;
    @Mock UserMapper userMapper;
    @Mock FileUploadService fileUploadService;

    @InjectMocks UserService userService;

    private User user;

    @BeforeEach
    void setUp() {
        user = new User();
        user.setId(UUID.randomUUID());
        user.setName("Maria");
        user.setEmail("maria@escola.com");
        when(currentUserProvider.getAuthenticatedUser()).thenReturn(user);
        when(userRepository.findUserProjectionById(any())).thenReturn(Optional.of(mock(UserProjection.class)));
        when(userMapper.toDTO(any())).thenReturn(new UserDTO());
    }

    private UpdateProfileDTO dto(String name, String avatar) {
        UpdateProfileDTO dto = new UpdateProfileDTO();
        dto.setName(name);
        dto.setAvatar(avatar);
        return dto;
    }

    @Test
    void trocaONomeSemEspacosNasPontas() {
        userService.updateProfile(dto("  Maria Clara  ", null));

        assertEquals("Maria Clara", user.getName());
        verify(userRepository).save(user);
    }

    @Test
    void recusaNomeCurtoDemais() {
        assertThrows(BadRequestException.class, () -> userService.updateProfile(dto(" a ", null)));
        verify(userRepository, never()).save(any());
    }

    @Test
    void recusaFotoQueNaoSejaHttps() {
        assertThrows(BadRequestException.class, () -> userService.updateProfile(dto(null, "http://site.com/foto.png")));
    }

    @Test
    void apagaAFotoAntigaQuandoEstavaNoNossoArmazenamento() {
        user.setAvatar("https://res.cloudinary.com/demo/image/upload/v1/antiga.jpg");

        userService.updateProfile(dto(null, "https://res.cloudinary.com/demo/image/upload/v2/nova.jpg"));

        assertEquals("https://res.cloudinary.com/demo/image/upload/v2/nova.jpg", user.getAvatar());
        verify(fileUploadService).deleteByUrl("https://res.cloudinary.com/demo/image/upload/v1/antiga.jpg");
    }

    @Test
    void naoApagaFotoDeContaGoogle() {
        user.setAvatar("https://lh3.googleusercontent.com/a/foto-google");

        userService.updateProfile(dto(null, "https://res.cloudinary.com/demo/image/upload/v2/nova.jpg"));

        verify(fileUploadService, never()).deleteByUrl(anyString());
    }

    @Test
    void avatarVazioRemoveAFoto() {
        user.setAvatar("https://res.cloudinary.com/demo/image/upload/v1/antiga.jpg");

        userService.updateProfile(dto(null, ""));

        assertNull(user.getAvatar());
        verify(fileUploadService).deleteByUrl("https://res.cloudinary.com/demo/image/upload/v1/antiga.jpg");
    }
}
