package project.linhadotempo.security;

import com.auth0.jwt.JWT;
import com.auth0.jwt.algorithms.Algorithm;
import com.auth0.jwt.exceptions.JWTVerificationException;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import project.linhadotempo.models.User;

import java.time.Clock;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Date;

@Service
public class JwtTokenProvider {

    @Value("${api.security.token.secret}")
    private String secret;

    private final Clock clock;

    public JwtTokenProvider(Clock clock) {
        this.clock = clock;
    }

    public String generateToken(User user) {
        return JWT.create()
                .withIssuer("Linha-Do-Tempo-api")
                .withSubject(user.getEmail())
                .withExpiresAt(Date.from(Instant.now(clock).plus(7, ChronoUnit.DAYS)))
                .sign(com.auth0.jwt.algorithms.Algorithm.HMAC256(secret));
    }

    public String validateToken(String token) {
        try {
            return JWT.require(Algorithm.HMAC256(secret))
                    .withIssuer("Linha-Do-Tempo-api")
                    .build()
                    .verify(token)
                    .getSubject();
        } catch (JWTVerificationException e) {
            return null;
        }
    }

}
