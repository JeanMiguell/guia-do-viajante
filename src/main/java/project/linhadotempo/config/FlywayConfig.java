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

    @Bean
    public FlywayMigrationStrategy flywayMigrationStrategy() {
        return flyway -> {
            ValidateResult result = flyway.validateWithResult();

            if (!result.validationSuccessful) {
                List<ValidateOutput> invalid = result.invalidMigrations;
                boolean onlyExpectedMismatches = !invalid.isEmpty() && invalid.stream().allMatch(o ->
                        INTENTIONALLY_CHANGED_VERSIONS.contains(o.version)
                                && o.errorDetails != null
                                && o.errorDetails.errorCode == ErrorCode.CHECKSUM_MISMATCH);

                if (onlyExpectedMismatches) {
                    log.warn("Realinhando checksum das migrations alteradas intencionalmente: {}",
                            invalid.stream().map(o -> o.version).toList());
                    flyway.repair();
                }
            }

            flyway.migrate();
        };
    }
}
