package project.linhadotempo.config;

import org.flywaydb.core.api.ErrorCode;
import org.flywaydb.core.api.ErrorDetails;
import org.flywaydb.core.api.output.ValidateOutput;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

/**
 * Banco vindo da v1: V24 aplicada com o conteúdo antigo e V25+ ainda pendentes.
 * O checksum da V24 tem que ser realinhado mesmo com migrations pendentes na fila.
 */
class FlywayConfigTest {

    private static ValidateOutput invalid(String version, ErrorCode code) {
        return new ValidateOutput(version, "desc", "V" + version + "__desc.sql", new ErrorDetails(code, "msg"));
    }

    @Test
    void repararV24MesmoComMigrationsPendentes() {
        List<ValidateOutput> invalid = List.of(
                invalid("24", ErrorCode.CHECKSUM_MISMATCH),
                invalid("25", ErrorCode.RESOLVED_VERSIONED_MIGRATION_NOT_APPLIED),
                invalid("46", ErrorCode.RESOLVED_VERSIONED_MIGRATION_NOT_APPLIED));

        List<ValidateOutput> problems = FlywayConfig.withoutPendingMigrations(invalid);

        assertEquals(1, problems.size());
        assertTrue(FlywayConfig.onlyExpectedChecksumMismatches(problems));
    }

    @Test
    void naoRepararQuandoSoHaMigrationsPendentes() {
        List<ValidateOutput> problems = FlywayConfig.withoutPendingMigrations(List.of(
                invalid("25", ErrorCode.RESOLVED_VERSIONED_MIGRATION_NOT_APPLIED),
                invalid("R", ErrorCode.RESOLVED_REPEATABLE_MIGRATION_NOT_APPLIED)));

        assertTrue(problems.isEmpty());
        assertFalse(FlywayConfig.onlyExpectedChecksumMismatches(problems));
    }

    @Test
    void naoRepararChecksumAlteradoDeOutraMigration() {
        List<ValidateOutput> problems = FlywayConfig.withoutPendingMigrations(List.of(
                invalid("24", ErrorCode.CHECKSUM_MISMATCH),
                invalid("10", ErrorCode.CHECKSUM_MISMATCH),
                invalid("25", ErrorCode.RESOLVED_VERSIONED_MIGRATION_NOT_APPLIED)));

        assertFalse(FlywayConfig.onlyExpectedChecksumMismatches(problems));
    }

    @Test
    void naoRepararV24ComErroDiferenteDeChecksum() {
        List<ValidateOutput> problems = FlywayConfig.withoutPendingMigrations(List.of(
                invalid("24", ErrorCode.FAILED_VERSIONED_MIGRATION)));

        assertFalse(FlywayConfig.onlyExpectedChecksumMismatches(problems));
    }
}
