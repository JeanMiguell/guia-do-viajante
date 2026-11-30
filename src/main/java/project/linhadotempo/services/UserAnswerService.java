package project.linhadotempo.services;

import java.time.Clock;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import project.linhadotempo.models.Answer;
import project.linhadotempo.models.Question;
import project.linhadotempo.models.User;
import project.linhadotempo.models.UserAnswer;
import project.linhadotempo.repositories.UserAnswerRepository;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class UserAnswerService {

    private final UserAnswerRepository repository;
    private final Clock clock;
    private final ReviewService reviewService;

    public int countCorrectByUnit(UUID userId, UUID unitId) {
        return repository.countCorrectByUserAndUnit(userId, unitId);
    }

    public void saveAnswer(User user, Question question, Answer answer, boolean isCorrect) {

        Optional<UserAnswer> existing =
                repository.findByUserIdAndQuestionId(user.getId(), question.getId());

        UserAnswer entity;
        if (existing.isPresent()) {
            entity = existing.get();

        } else {
            entity = new UserAnswer();
            entity.setUser(user);
            entity.setQuestion(question);

        }
        entity.setAnswer(answer);
        entity.setIsCorrect(isCorrect);
        // Sempre marca a data: a retomada usa updatedDateAt para saber se a resposta é da tentativa atual.
        entity.setUpdatedDateAt(java.time.Instant.now(clock));
        repository.save(entity);

        // Errou no exercício: a questão entra na revisão.
        if (!isCorrect) {
            reviewService.recordWrong(user, question);
        }
    }

    public List<UserAnswer> findByUserAndActivity(UUID userId, UUID activityId) {
        return repository.findByUserIdAndQuestionActivityId(userId, activityId);
    }
}
