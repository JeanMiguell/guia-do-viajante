package project.linhadotempo.config;

import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;
import project.linhadotempo.enums.UserAuth;
import project.linhadotempo.enums.UserType;
import project.linhadotempo.models.User;
import project.linhadotempo.models.UserTimeline;
import project.linhadotempo.repositories.TimelineRepository;
import project.linhadotempo.repositories.UserRepository;
import project.linhadotempo.repositories.UserTimelineRepository;

import java.util.UUID;

/**
 * Garante a conta admin a partir do ambiente (ADMIN_NAME, ADMIN_EMAIL, ADMIN_PASSWORD):
 * <ol>
 *   <li>cria o admin, ou atualiza nome/senha se ele já existir;</li>
 *   <li>remove a conta admin legada (criada pela antiga V24 com senha exposta no git),
 *       transferindo antes as timelines dela para o novo admin;</li>
 *   <li>define o admin como dono da timeline padrão do sistema.</li>
 * </ol>
 * Roda a cada inicialização e é idempotente.
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class AdminUserInitializer implements ApplicationRunner {

    private static final String LEGACY_ADMIN_EMAIL = "admin@gmail.com";

    private final UserRepository userRepository;
    private final TimelineRepository timelineRepository;
    private final UserTimelineRepository userTimelineRepository;
    private final PasswordEncoder passwordEncoder;
    private final JdbcTemplate jdbcTemplate;

    @Value("${app.admin.name:Admin}")
    private String adminName;

    @Value("${app.admin.email:}")
    private String adminEmail;

    @Value("${app.admin.password:}")
    private String adminPassword;

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        if (adminEmail.isBlank() || adminPassword.isBlank()) {
            log.warn("ADMIN_EMAIL/ADMIN_PASSWORD não configurados: conta admin não será criada nem atualizada.");
            return;
        }

        String email = adminEmail.trim().toLowerCase();
        User admin = upsertAdmin(email);

        if (!email.equals(LEGACY_ADMIN_EMAIL)) {
            userRepository.findByEmail(LEGACY_ADMIN_EMAIL)
                    .ifPresent(legacy -> removeLegacyAdmin(legacy.getId(), admin.getId()));
        }

        assignDefaultTimeline(admin);
    }

    private User upsertAdmin(String email) {
        User admin = userRepository.findByEmail(email).orElseGet(User::new);
        boolean isNew = admin.getId() == null;

        admin.setEmail(email);
        admin.setName(adminName.isBlank() ? "Admin" : adminName.trim());
        if (admin.getPassword() == null || !passwordEncoder.matches(adminPassword, admin.getPassword())) {
            admin.setPassword(passwordEncoder.encode(adminPassword));
        }
        admin.setAuthProvider(UserAuth.LOCAL);
        admin.setUserType(UserType.TEACHER);
        admin.setAdditionalDataCompleted(true);

        User saved = userRepository.saveAndFlush(admin);
        log.info(isNew ? "Conta admin criada." : "Conta admin verificada/atualizada.");
        return saved;
    }

    private void removeLegacyAdmin(UUID legacyId, UUID adminId) {
        int moved = jdbcTemplate.update(
                "UPDATE timelines SET user_id = ?, updated_date_at = NOW() WHERE user_id = ?", adminId, legacyId);
        jdbcTemplate.update("DELETE FROM user_answers WHERE user_id = ?", legacyId);
        jdbcTemplate.update("DELETE FROM activity_result WHERE user_id = ?", legacyId);
        jdbcTemplate.update("DELETE FROM user_unit_progress WHERE user_id = ?", legacyId);
        jdbcTemplate.update("DELETE FROM user_timelines WHERE user_id = ?", legacyId);
        jdbcTemplate.update("DELETE FROM users WHERE id = ?", legacyId);
        log.warn("Conta admin legada removida; {} timeline(s) transferida(s) para o novo admin.", moved);
    }

    private void assignDefaultTimeline(User admin) {
        timelineRepository.findByIsDefaultTrue().ifPresent(timeline -> {
            if (timeline.getUser() == null || !admin.getId().equals(timeline.getUser().getId())) {
                timeline.setUser(admin);
                timelineRepository.save(timeline);
            }
            if (!userTimelineRepository.existsByUserIdAndTimelineId(admin.getId(), timeline.getId())) {
                UserTimeline link = new UserTimeline();
                link.setUser(admin);
                link.setTimeline(timeline);
                link.setAccepted(true);
                userTimelineRepository.save(link);
            }
        });
    }
}
