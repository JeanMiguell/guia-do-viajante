package project.linhadotempo.services;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import project.linhadotempo.dtos.users.CompleteProfileDTO;
import project.linhadotempo.dtos.users.StudentListDTO;
import project.linhadotempo.dtos.users.UpdateProfileDTO;
import project.linhadotempo.dtos.users.UserDTO;
import project.linhadotempo.enums.UserAuth;
import project.linhadotempo.enums.UserType;
import project.linhadotempo.exceptions.BadRequestException;
import project.linhadotempo.exceptions.ResourceNotFoundException;
import project.linhadotempo.exceptions.UnauthorizedException;
import project.linhadotempo.mappers.UserMapper;
import project.linhadotempo.models.User;
import project.linhadotempo.projections.UserProjection;
import project.linhadotempo.repositories.UserRepository;
import project.linhadotempo.utils.CurrentUserProvider;

import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class UserService {

    private final UserRepository userRepository;
    private final CurrentUserProvider currentUserProvider;
    private final UserMapper userMapper;
    private final FileUploadService fileUploadService;

    private final String USER_NOT_FOUND_MESSAGE = "Usuário não encontrado.";

    public List<StudentListDTO> findAllStudents(UUID timelineId) {

        User currentUser = currentUserProvider.getAuthenticatedUser();

        if (currentUser.getUserType() != UserType.TEACHER) {
            throw new UnauthorizedException("Somente professores podem visualizar estudantes.");
        }

        return userRepository.findAllStudents(timelineId)
                .stream()
                .map(student -> new StudentListDTO(
                        student.getId(),
                        student.getName(),
                        student.getEmail(),
                        student.getAvatar(),
                        student.getAlreadyInvited(),
                        student.getAlreadyJoined()
                ))
                .toList();
    }

    public User findUserById(UUID userId) {
        return userRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException(USER_NOT_FOUND_MESSAGE));
    }

    public UserDTO findUserDTOById() {
        UUID userId = currentUserProvider.getAuthenticatedUser().getId();
        UserProjection projection = userRepository.findUserProjectionById(userId)
                .orElseThrow(() -> new ResourceNotFoundException(USER_NOT_FOUND_MESSAGE));

        UserDTO dto = userMapper.toDTO(projection);
        dto.setAdditionalDataCompleted(Boolean.TRUE.equals(projection.getAdditionalDataCompleted()));
        return dto;
    }

    /**
     * Atualiza o nome e/ou a foto do próprio usuário. Campos nulos não mudam;
     * avatar vazio remove a foto. A foto antiga só é apagada se estava no nosso
     * armazenamento (Cloudinary): a de uma conta Google não é nossa.
     */
    @Transactional
    public UserDTO updateProfile(UpdateProfileDTO dto) {
        User user = currentUserProvider.getAuthenticatedUser();

        if (dto.getName() != null) {
            String name = dto.getName().trim();
            if (name.length() < 2) {
                throw new BadRequestException("O nome deve ter pelo menos 2 caracteres.");
            }
            user.setName(name);
        }

        String oldAvatar = null;
        if (dto.getAvatar() != null) {
            String avatar = dto.getAvatar().isBlank() ? null : dto.getAvatar().trim();
            if (avatar != null && !avatar.startsWith("https://")) {
                throw new BadRequestException("Endereço da foto inválido.");
            }
            if (!java.util.Objects.equals(avatar, user.getAvatar())) {
                oldAvatar = user.getAvatar();
                user.setAvatar(avatar);
            }
        }

        userRepository.save(user);

        if (oldAvatar != null && oldAvatar.contains("res.cloudinary.com")) {
            fileUploadService.deleteByUrl(oldAvatar);
        }

        return findUserDTOById();
    }

    @Transactional
    public void completeProfile(CompleteProfileDTO dto) {
        User user = currentUserProvider.getAuthenticatedUser();

        if (user.getAuthProvider() != UserAuth.GOOGLE) {
            throw new UnauthorizedException("Apenas usuários autenticados via Google precisam completar o perfil.");
        }

        if (Boolean.TRUE.equals(user.getAdditionalDataCompleted())) {
            throw new BadRequestException("Perfil já está completo.");
        }

        user.setBirthDate(dto.getBirthDate());
        user.setGender(dto.getGender());
        user.setUserType(dto.getUserType());
        user.setAdditionalDataCompleted(true);

        userRepository.save(user);
    }

    public void deleteUserById(UUID userId) {
        User currentUser = currentUserProvider.getAuthenticatedUser();

        if (!currentUser.getId().equals(userId)) {
            throw new UnauthorizedException("Você não tem permissão para deletar este usuário.");
        }

        User user = findUserById(userId);
        userRepository.delete(user);
    }
}