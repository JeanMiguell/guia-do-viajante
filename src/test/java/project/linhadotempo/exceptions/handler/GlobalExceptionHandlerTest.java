package project.linhadotempo.exceptions.handler;

import org.junit.jupiter.api.Test;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import project.linhadotempo.exceptions.BadRequestException;
import project.linhadotempo.exceptions.ConflictException;
import project.linhadotempo.exceptions.ResourceNotFoundException;
import project.linhadotempo.exceptions.UnauthorizedException;

import java.time.Clock;
import java.time.Instant;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.Map;

import static org.junit.jupiter.api.Assertions.assertEquals;

class GlobalExceptionHandlerTest {

    private final Clock fixed = Clock.fixed(Instant.parse("2026-11-12T15:00:00Z"), ZoneId.of("America/Sao_Paulo"));
    private final GlobalExceptionHandler handler = new GlobalExceptionHandler(fixed);

    @SuppressWarnings("unchecked")
    private Map<String, Object> body(ResponseEntity<Object> response) {
        return (Map<String, Object>) response.getBody();
    }

    @Test
    void badRequestDoProjetoViraStatus400ComAMensagem() {
        // Antes caía no tratamento genérico e devolvia 500.
        ResponseEntity<Object> response = handler.handleDomain(new BadRequestException("O nome deve ter pelo menos 2 caracteres."));

        assertEquals(HttpStatus.BAD_REQUEST, response.getStatusCode());
        assertEquals("O nome deve ter pelo menos 2 caracteres.", body(response).get(GlobalExceptionHandler.KEY_MESSAGE));
    }

    @Test
    void cadaExcecaoDoDominioTemSeuStatus() {
        assertEquals(HttpStatus.NOT_FOUND, handler.handleDomain(new ResourceNotFoundException("x")).getStatusCode());
        assertEquals(HttpStatus.CONFLICT, handler.handleDomain(new ConflictException("x")).getStatusCode());
        assertEquals(HttpStatus.UNAUTHORIZED, handler.handleDomain(new UnauthorizedException("x")).getStatusCode());
    }

    @Test
    void erroInesperadoNaoExpoeDetalhesInternos() {
        ResponseEntity<Object> response = handler.handleGeneric(new IllegalStateException("detalhe interno do banco"));

        assertEquals(HttpStatus.INTERNAL_SERVER_ERROR, response.getStatusCode());
        assertEquals(GlobalExceptionHandler.DEFAULT_MESSAGE, body(response).get(GlobalExceptionHandler.KEY_MESSAGE));
    }

    @Test
    void corpoUsaOHorarioDoClockComFusoDefinido() {
        Map<String, Object> body = body(handler.handleDomain(new ConflictException("Email já está em uso")));

        // 15:00 UTC = 12:00 em São Paulo
        assertEquals(LocalDateTime.of(2026, 11, 12, 12, 0), body.get(GlobalExceptionHandler.KEY_TIMESTAMP));
        assertEquals(409, body.get(GlobalExceptionHandler.KEY_STATUS));
        assertEquals("Conflict", body.get(GlobalExceptionHandler.KEY_ERROR));
    }
}
