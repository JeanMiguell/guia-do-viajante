package project.linhadotempo.exceptions.handler;

import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.HttpStatusCode;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.FieldError;
import org.springframework.web.HttpRequestMethodNotSupportedException;
import org.springframework.web.bind.MethodArgumentNotValidException;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.context.request.WebRequest;
import org.springframework.web.multipart.MaxUploadSizeExceededException;
import org.springframework.web.servlet.NoHandlerFoundException;
import org.springframework.web.servlet.mvc.method.annotation.ResponseEntityExceptionHandler;
import project.linhadotempo.exceptions.BadRequestException;
import project.linhadotempo.exceptions.ConflictException;
import project.linhadotempo.exceptions.EntityNotFoundException;
import project.linhadotempo.exceptions.ExceptionResponse;
import project.linhadotempo.exceptions.InvalidValueException;
import project.linhadotempo.exceptions.NoContentException;
import project.linhadotempo.exceptions.ResourceAlreadyExistsException;
import project.linhadotempo.exceptions.ResourceNotFoundException;
import project.linhadotempo.exceptions.UnauthorizedException;

import java.time.Clock;
import java.time.LocalDateTime;
import java.util.Date;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Transforma exceções em respostas HTTP. Todas as respostas de erro saem de um
 * único método (body), com o mesmo formato: timestamp, status, error e message.
 */
@ControllerAdvice
public class GlobalExceptionHandler extends ResponseEntityExceptionHandler {

    static final String KEY_TIMESTAMP = "timestamp";
    static final String KEY_STATUS = "status";
    static final String KEY_ERROR = "error";
    static final String KEY_MESSAGE = "message";

    static final String DEFAULT_MESSAGE = "Ocorreu um erro inesperado. Por favor, tente novamente mais tarde.";

    /** Exceções do domínio e o status HTTP de cada uma. */
    private static final Map<Class<? extends RuntimeException>, HttpStatus> DOMAIN_STATUS = Map.of(
            ResourceNotFoundException.class, HttpStatus.NOT_FOUND,
            EntityNotFoundException.class, HttpStatus.NOT_FOUND,
            ConflictException.class, HttpStatus.CONFLICT,
            ResourceAlreadyExistsException.class, HttpStatus.CONFLICT,
            BadRequestException.class, HttpStatus.BAD_REQUEST,
            InvalidValueException.class, HttpStatus.BAD_REQUEST,
            UnauthorizedException.class, HttpStatus.UNAUTHORIZED,
            NoContentException.class, HttpStatus.NO_CONTENT
    );

    private final Clock clock;

    public GlobalExceptionHandler(Clock clock) {
        this.clock = clock;
    }

    @ExceptionHandler({
            ResourceNotFoundException.class,
            EntityNotFoundException.class,
            ConflictException.class,
            ResourceAlreadyExistsException.class,
            BadRequestException.class,
            InvalidValueException.class,
            UnauthorizedException.class,
            NoContentException.class
    })
    public ResponseEntity<Object> handleDomain(RuntimeException ex) {
        HttpStatus status = DOMAIN_STATUS.getOrDefault(ex.getClass(), HttpStatus.BAD_REQUEST);
        return body(status, ex.getMessage());
    }

    @ExceptionHandler(Exception.class)
    public ResponseEntity<Object> handleGeneric(Exception ex) {
        logger.error("Erro não tratado", ex);
        return body(HttpStatus.INTERNAL_SERVER_ERROR, DEFAULT_MESSAGE);
    }

    @Override
    protected ResponseEntity<Object> handleNoHandlerFoundException(
            NoHandlerFoundException ex, HttpHeaders headers, HttpStatusCode status, WebRequest request) {
        return body(HttpStatus.NOT_FOUND, "Rota não encontrada: " + ex.getRequestURL());
    }

    @Override
    protected ResponseEntity<Object> handleHttpRequestMethodNotSupported(
            HttpRequestMethodNotSupportedException ex, HttpHeaders headers, HttpStatusCode status, WebRequest request) {
        return body(HttpStatus.METHOD_NOT_ALLOWED, "Método HTTP não suportado: " + ex.getMethod());
    }

    @Override
    protected ResponseEntity<Object> handleMethodArgumentNotValid(
            MethodArgumentNotValidException ex, HttpHeaders headers, HttpStatusCode status, WebRequest request) {

        Map<String, String> errors = new HashMap<>();
        for (FieldError err : ex.getBindingResult().getFieldErrors()) {
            errors.put(err.getField(), err.getDefaultMessage());
        }

        ExceptionResponse response = new ExceptionResponse(
                Date.from(clock.instant()),
                "Erro de validação",
                request.getDescription(false));
        response.setValidationErrors(errors);

        return new ResponseEntity<>(response, HttpStatus.BAD_REQUEST);
    }

    @Override
    protected ResponseEntity<Object> handleMaxUploadSizeExceededException(
            MaxUploadSizeExceededException ex, HttpHeaders headers, HttpStatusCode status, WebRequest request) {
        return body(HttpStatus.PAYLOAD_TOO_LARGE, "Arquivo muito grande. O limite é de 10 MB.");
    }

    /** Corpo padrão de erro. */
    ResponseEntity<Object> body(HttpStatus status, String message) {
        Map<String, Object> body = new LinkedHashMap<>();
        body.put(KEY_TIMESTAMP, LocalDateTime.now(clock));
        body.put(KEY_STATUS, status.value());
        body.put(KEY_ERROR, status.getReasonPhrase());
        body.put(KEY_MESSAGE, message);
        return new ResponseEntity<>(body, status);
    }
}
