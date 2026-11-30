package project.linhadotempo.services;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import project.linhadotempo.dtos.questions.AlternativeDTO;
import project.linhadotempo.dtos.questions.AnswerRequestDTO;
import project.linhadotempo.dtos.review.ReviewAnswerResultDTO;
import project.linhadotempo.dtos.review.ReviewQuestionDTO;
import project.linhadotempo.dtos.review.ReviewSessionDTO;
import project.linhadotempo.enums.ActivityType;
import project.linhadotempo.enums.QuestionType;
import project.linhadotempo.exceptions.BadRequestException;
import project.linhadotempo.exceptions.ResourceNotFoundException;
import project.linhadotempo.models.Activity;
import project.linhadotempo.models.Answer;
import project.linhadotempo.models.HistoryEvent;
import project.linhadotempo.models.Question;
import project.linhadotempo.models.ReviewItem;
import project.linhadotempo.models.User;
import project.linhadotempo.repositories.ReviewItemRepository;
import project.linhadotempo.utils.CurrentUserProvider;
import project.linhadotempo.utils.TextNormalizer;

import java.time.Clock;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Set;
import java.util.UUID;

/**
 * Revisão: as questões que o aluno errou voltam em rodadas curtas.
 * Acertando duas vezes seguidas, a questão sai da lista. Não mexe na nota dos exercícios.
 */
@Service
@RequiredArgsConstructor
public class ReviewService {

    /** Questões por rodada. */
    static final int SESSION_SIZE = 5;
    /** Acertos seguidos para a questão sair da revisão. */
    static final int STREAK_TO_MASTER = 2;

    private static final Set<QuestionType> SUPPORTED =
            Set.of(QuestionType.MULTIPLE_CHOICE, QuestionType.TRUE_FALSE, QuestionType.FILL_IN_THE_BLANK);

    private final ReviewItemRepository repository;
    private final TimelineAccessService timelineAccessService;
    private final CurrentUserProvider currentUserProvider;
    private final Clock clock;

    /** Chamado quando o aluno erra uma questão de exercício: entra (ou volta) para a revisão. */
    public void recordWrong(User user, Question question) {
        if (!canReview(question)) return;

        ReviewItem item = repository.findByUserIdAndQuestionId(user.getId(), question.getId())
                .orElse(null);

        if (item == null) {
            item = new ReviewItem();
            item.setUser(user);
            item.setQuestion(question);
            item.setTimesWrong(1);
        } else {
            item.setTimesWrong(item.getTimesWrong() + 1);
        }
        item.setCorrectStreak(0);
        item.setMastered(false);
        repository.save(item);
    }

    /** Avaliações ficam de fora: são feitas uma vez e valem nota. */
    static boolean canReview(Question question) {
        Activity activity = question.getActivity();
        return question.getType() != null
                && SUPPORTED.contains(question.getType())
                && activity != null
                && activity.getType() != ActivityType.ASSESSMENT;
    }

    @Transactional(readOnly = true)
    public ReviewSessionDTO getSession(UUID timelineId) {
        User user = currentUserProvider.getAuthenticatedUser();
        timelineAccessService.requireRead(timelineId, user);

        List<ReviewQuestionDTO> questions = repository
                .findPending(user.getId(), timelineId, PageRequest.of(0, SESSION_SIZE))
                .stream()
                .map(this::toQuestionDTO)
                .toList();

        return new ReviewSessionDTO(
                repository.countPending(user.getId(), timelineId),
                repository.countMastered(user.getId(), timelineId),
                questions
        );
    }

    @Transactional
    public ReviewAnswerResultDTO answer(UUID questionId, AnswerRequestDTO request) {
        User user = currentUserProvider.getAuthenticatedUser();

        ReviewItem item = repository.findByUserIdAndQuestionId(user.getId(), questionId)
                .orElseThrow(() -> new ResourceNotFoundException("Esta questão não está na sua revisão."));

        Question question = item.getQuestion();
        List<Answer> correctAnswers = question.getAnswers().stream()
                .filter(a -> Boolean.TRUE.equals(a.getIsCorrect()))
                .toList();
        Answer firstCorrect = correctAnswers.isEmpty() ? null : correctAnswers.get(0);
        boolean typed = question.getType() == QuestionType.FILL_IN_THE_BLANK;

        boolean correct;
        if (typed) {
            correct = correctAnswers.stream()
                    .anyMatch(a -> TextNormalizer.equivalent(a.getText(), request.getTypedAnswer()));
        } else {
            if (request.getSelectedAlternativeId() == null) {
                throw new BadRequestException("Selecione uma alternativa.");
            }
            Answer selected = question.getAnswers().stream()
                    .filter(a -> a.getId().equals(request.getSelectedAlternativeId()))
                    .findFirst()
                    .orElseThrow(() -> new BadRequestException("Resposta não pertence à pergunta."));
            correct = Boolean.TRUE.equals(selected.getIsCorrect());
        }

        item.setLastReviewedAt(LocalDateTime.now(clock));
        if (correct) {
            item.setCorrectStreak(item.getCorrectStreak() + 1);
            if (item.getCorrectStreak() >= STREAK_TO_MASTER) {
                item.setMastered(true);
            }
        } else {
            item.setCorrectStreak(0);
            item.setTimesWrong(item.getTimesWrong() + 1);
        }
        repository.save(item);

        return new ReviewAnswerResultDTO(
                correct,
                typed || firstCorrect == null ? null : firstCorrect.getId(),
                firstCorrect != null ? firstCorrect.getText() : null,
                question.getExplanation(),
                item.getCorrectStreak(),
                item.isMastered()
        );
    }

    private ReviewQuestionDTO toQuestionDTO(ReviewItem item) {
        Question q = item.getQuestion();
        Activity activity = q.getActivity();

        List<AlternativeDTO> alternatives = new ArrayList<>();
        if (q.getType() != QuestionType.FILL_IN_THE_BLANK && q.getAnswers() != null) {
            q.getAnswers().forEach(a -> alternatives.add(new AlternativeDTO(a.getId(), a.getText())));
            // Verdadeiro/Falso fica na ordem cadastrada; as outras embaralham.
            if (q.getType() != QuestionType.TRUE_FALSE) {
                Collections.shuffle(alternatives);
            }
        }

        HistoryEvent event = activity.getUnit() != null
                ? activity.getUnit().getHistoryEvent()
                : activity.getHistoryEvent();

        return new ReviewQuestionDTO(
                q.getId(),
                q.getStatement(),
                q.getType().name(),
                alternatives,
                q.getHint(),
                event != null ? event.getName() : null,
                activity.getUnit() != null ? activity.getUnit().getTitle() : null,
                item.getCorrectStreak()
        );
    }
}
