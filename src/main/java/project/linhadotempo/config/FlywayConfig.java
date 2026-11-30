package project.linhadotempo.config;

import lombok.extern.slf4j.Slf4j;
import org.flywaydb.core.api.ErrorCode;
import org.flywaydb.core.api.output.ValidateOutput;
import org.flywaydb.core.api.output.ValidateResult;
import org.springframework.boot.autoconfigure.flyway.FlywayMigrationStrategy;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.List;
import java.util.Set;

@Slf4j
@Configuration
public class FlywayConfig {

    /**
     * Migrations whose content was deliberately changed after being applied
     * (e.g. to remove hardcoded credentials). A checksum mismatch on these
     * versions is expected and is repaired; any other validation error still
     * fails the startup as usual.
     */
    private static final Set<String> INTENTIONALLY_CHANGED_VERSIONS = Set.of("24");

    /**
     * Migrations that exist locally but were not applied yet. A standalone
     * {@code validate} reports them as invalid, but they are exactly what
     * {@code migrate} is about to apply, so they are not a validation problem.
     */
    private static final Set<ErrorCode> PENDING_MIGRATION_CODES = Set.of(
            ErrorCode.RESOLVED_VERSIONED_MIGRATION_NOT_APPLIED,
            ErrorCode.RESOLVED_REPEATABLE_MIGRATION_NOT_APPLIED);

    @Bean
    public FlywayMigrationStrategy flywayMigrationStrategy() {
        return flyway -> {
            ValidateResult result = flyway.validateWithResult();

            if (!result.validationSuccessful) {
                List<ValidateOutput> problems = withoutPendingMigrations(result.invalidMigrations);

                if (onlyExpectedChecksumMismatches(problems)) {
                    log.warn("Realinhando checksum das migrations alteradas intencionalmente: {}",
                            problems.stream().map(o -> o.version).toList());
                    flyway.repair();
                }
            }

            flyway.migrate();
        };
    }

    static List<ValidateOutput> withoutPendingMigrations(List<ValidateOutput> invalid) {
        return invalid.stream()
                .filter(o -> o.errorDetails == null || !PENDING_MIGRATION_CODES.contains(o.errorDetails.errorCode))
                .toList();
    }

    static boolean onlyExpectedChecksumMismatches(List<ValidateOutput> problems) {
        return !problems.isEmpty() && problems.stream().allMatch(o ->
                INTENTIONALLY_CHANGED_VERSIONS.contains(o.version)
                        && o.errorDetails != null
                        && o.errorDetails.errorCode == ErrorCode.CHECKSUM_MISMATCH);
    }
}
