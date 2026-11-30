package project.linhadotempo.services;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import project.linhadotempo.dtos.progress.ActivityResultDetailDTO;
import project.linhadotempo.dtos.progress.EventProgressDTO;
import project.linhadotempo.dtos.progress.ExerciseProgressDTO;
import project.linhadotempo.dtos.progress.UnitProgressDTO;
import project.linhadotempo.dtos.progress.QuestionAnswerDetailDTO;
import project.linhadotempo.dtos.progress.StudentDetailedProgressDTO;
import project.linhadotempo.dtos.progress.StudentProgressSummaryDTO;
import project.linhadotempo.models.Answer;
import project.linhadotempo.models.UserAnswer;
import project.linhadotempo.enums.ActivityType;
import project.linhadotempo.exceptions.ResourceNotFoundException;
import project.linhadotempo.exceptions.UnauthorizedException;
import project.linhadotempo.models.Activity;
import project.linhadotempo.models.ActivityResult;
import project.linhadotempo.models.Unit;
import project.linhadotempo.models.UserUnitProgress;
import project.linhadotempo.projections.HistoryEventProjection;
import project.linhadotempo.repositories.ActivityRepository;
import project.linhadotempo.repositories.HistoryEventRepository;
import project.linhadotempo.repositories.JournalEntryRepository;
import project.linhadotempo.models.JournalEntry;
import project.linhadotempo.repositories.UnitRepository;
import project.linhadotempo.models.Timeline;
import project.linhadotempo.models.User;
import project.linhadotempo.models.UserTimeline;
import project.linhadotempo.repositories.ActivityResultRepository;
import project.linhadotempo.repositories.TimelineRepository;
import project.linhadotempo.repositories.UserAnswerRepository;
import project.linhadotempo.repositories.UserTimelineRepository;
import project.linhadotempo.repositories.UserUnitProgressRepository;
import project.linhadotempo.utils.CurrentUserProvider;

import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.UUID;
import java.util.function.Function;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class TeacherProgressService {

    private final CurrentUserProvider currentUserProvider;
    private final TimelineRepository timelineRepository;
    private final UserTimelineRepository userTimelineRepository;
    private final UserUnitProgressRepository userUnitProgressRepository;
    private final ActivityResultRepository activityResultRepository;
    private final UserAnswerRepository userAnswerRepository;
    private final HistoryEventRepository historyEventRepository;
    private final UnitRepository unitRepository;
    private final ActivityRepository activityRepository;
    private final JournalEntryRepository journalEntryRepository;

    @Transactional(readOnly = true)
    public Page<StudentProgressSummaryDTO> getStudentsSummary(UUID timelineId, Pageable pageable) {

        User teacher = currentUserProvider.getAuthenticatedUser();
        Timeline timeline = findTimelineAndValidateOwner(timelineId, teacher);

        long totalUnits = userUnitProgressRepository.countTotalUnitsByTimeline(timelineId);

        return userTimelineRepository
                .findByTimelineIdAndAcceptedTrue(timelineId, pageable)
                .map(ut -> toSummary(ut.getUser(), timeline, totalUnits));
    }

    @Transactional(readOnly = true)
    public StudentDetailedProgressDTO getStudentDetail(UUID timelineId, UUID studentId) {

        User teacher = currentUserProvider.getAuthenticatedUser();
        findTimelineAndValidateOwner(timelineId, teacher);

        long totalUnits = userUnitProgressRepository.countTotalUnitsByTimeline(timelineId);
        long unitsCompleted = userUnitProgressRepository.countCompletedByUserAndTimeline(studentId, timelineId);

        List<ActivityResult> results = activityResultRepository.findByUserAndTimeline(studentId, timelineId);

        List<ActivityResultDetailDTO> fixation = toDetailList(results, ActivityType.FIXATION);
        List<ActivityResultDetailDTO> evaluative = toDetailList(results, ActivityType.EVALUATIVE);
        List<ActivityResultDetailDTO> assessment = toDetailList(results, ActivityType.ASSESSMENT);

        User student = results.isEmpty()
                ? userTimelineRepository
                        .findByTimelineIdAndUserIdAndAcceptedTrue(timelineId, studentId)
                        .map(UserTimeline::getUser)
                        .orElseThrow(() -> new ResourceNotFoundException("Estudante não encontrado nesta linha do tempo."))
                : results.get(0).getUser();

        return new StudentDetailedProgressDTO(
                student.getId(),
                student.getName(),
                student.getEmail(),
                unitsCompleted,
                totalUnits,
                fixation,
                evaluative,
                assessment,
                student.getAvatar(),
                buildEvents(studentId, timelineId, results)
        );
    }

    private StudentProgressSummaryDTO toSummary(User student, Timeline timeline, long totalUnits) {

        UUID timelineId = timeline.getId();
        UUID studentId = student.getId();

        long unitsCompleted = userUnitProgressRepository
                .countCompletedByUserAndTimeline(studentId, timelineId);
        long activitiesApproved = activityResultRepository
                .countApprovedByUserAndTimeline(studentId, timelineId);
        long activitiesAttempted = activityResultRepository
                .countAttemptedByUserAndTimeline(studentId, timelineId);

        return new StudentProgressSummaryDTO(
                studentId,
                student.getName(),
                student.getEmail(),
                unitsCompleted,
                totalUnits,
                activitiesApproved,
                activitiesAttempted,
                student.getAvatar()
        );
    }

    private List<ActivityResultDetailDTO> toDetailList(List<ActivityResult> results, ActivityType type) {
        return results.stream()
                .filter(r -> r.getActivity().getType() == type)
                .map(r -> toDetail(r, type))
                .toList();
    }

    private ActivityResultDetailDTO toDetail(ActivityResult r, ActivityType type) {
        List<QuestionAnswerDetailDTO> questions = type == ActivityType.ASSESSMENT
                ? buildQuestionDetails(r.getUser().getId(), r.getActivity().getId())
                : List.of();

        return new ActivityResultDetailDTO(
                r.getActivity().getId(),
                r.getActivity().getTitle(),
                type,
                r.getScore(),
                r.getCorrectAnswers(),
                r.getTotalQuestions(),
                r.getApproved(),
                r.getCompletedAt(),
                questions,
                r.getActivity().getMinimumScore()
        );
    }

    private List<QuestionAnswerDetailDTO> buildQuestionDetails(UUID studentId, UUID activityId) {
        List<UserAnswer> answers = userAnswerRepository.findByUserIdAndQuestionActivityId(studentId, activityId);
        return answers.stream().map(ua -> {
            String correctAnswer = ua.getQuestion().getAnswers().stream()
                    .filter(a -> Boolean.TRUE.equals(a.getIsCorrect()))
                    .map(Answer::getText)
                    .findFirst()
                    .orElse(null);

            String studentAnswer = ua.getAnswer() != null ? ua.getAnswer().getText() : null;

            return new QuestionAnswerDetailDTO(
                    ua.getQuestion().getStatement(),
                    studentAnswer,
                    correctAnswer,
                    ua.getIsCorrect()
            );
        }).toList();
    }

    /**
     * Agrupa o progresso por evento (na ordem da linha do tempo) e, dentro dele, por unidade.
     * Cada exercício de fixação aparece uma vez, com o número de tentativas e as notas,
     * em vez de uma linha por tentativa. A avaliação final fica junto do seu evento.
     */
    private List<EventProgressDTO> buildEvents(UUID studentId, UUID timelineId, List<ActivityResult> results) {

        // Tentativas por atividade, em ordem cronológica.
        Map<UUID, List<ActivityResult>> byActivity = results.stream()
                .sorted(Comparator.comparing(ActivityResult::getCompletedAt,
                        Comparator.nullsFirst(Comparator.naturalOrder())))
                .collect(Collectors.groupingBy(r -> r.getActivity().getId()));

        List<HistoryEventProjection> events = historyEventRepository.findAllByTimelineIdOrderByStartYearAsc(timelineId);

        Map<UUID, JournalEntry> journal = journalEntryRepository
                .findByUserIdAndHistoryEventTimelineId(studentId, timelineId).stream()
                .collect(Collectors.toMap(j -> j.getHistoryEvent().getId(), Function.identity(), (a, b) -> a));

        return events.stream().map(event -> {

            Map<UUID, UserUnitProgress> progress = userUnitProgressRepository
                    .findByUserIdAndUnitEventId(studentId, event.getId()).stream()
                    .collect(Collectors.toMap(p -> p.getUnit().getId(), Function.identity(), (a, b) -> a));

            List<UnitProgressDTO> units = unitRepository.findByHistoryEventIdOrderByOrderIndexAsc(event.getId())
                    .stream()
                    .map(unit -> toUnitProgress(unit, progress.get(unit.getId()), byActivity))
                    .toList();

            int completed = (int) units.stream().filter(u -> "COMPLETED".equals(u.getStatus())).count();

            List<Activity> assessments = activityRepository.findByHistoryEventId(event.getId()).stream()
                    .filter(a -> a.getType() == ActivityType.ASSESSMENT)
                    .toList();

            ActivityResultDetailDTO assessment = assessments.stream()
                    .map(a -> byActivity.getOrDefault(a.getId(), List.of()))
                    .filter(list -> !list.isEmpty())
                    .map(list -> list.get(list.size() - 1))
                    .findFirst()
                    .map(r -> toDetail(r, ActivityType.ASSESSMENT))
                    .orElse(null);

            return new EventProgressDTO(
                    event.getId(),
                    event.getName(),
                    event.getImageUrl(),
                    completed,
                    units.size(),
                    !assessments.isEmpty(),
                    assessment,
                    units,
                    journal.containsKey(event.getId()) ? journal.get(event.getId()).getText() : null,
                    journal.containsKey(event.getId()) ? journal.get(event.getId()).getUpdatedDateAt() : null
            );
        }).toList();
    }

    private UnitProgressDTO toUnitProgress(Unit unit, UserUnitProgress progress,
                                           Map<UUID, List<ActivityResult>> byActivity) {

        String status = progress == null ? "PENDING"
                : Boolean.TRUE.equals(progress.getCompleted()) ? "COMPLETED" : "IN_PROGRESS";

        List<ExerciseProgressDTO> exercises = activityRepository.findByUnitId(unit.getId()).stream()
                .filter(a -> a.getType() != ActivityType.ASSESSMENT)
                .map(a -> {
                    List<ActivityResult> attempts = byActivity.getOrDefault(a.getId(), List.of());
                    List<Integer> scores = attempts.stream().map(ActivityResult::getScore).toList();
                    ActivityResult last = attempts.isEmpty() ? null : attempts.get(attempts.size() - 1);
                    int totalQuestions = last != null && last.getTotalQuestions() != null
                            ? last.getTotalQuestions()
                            : a.getQuestions() != null ? a.getQuestions().size() : 0;
                    return new ExerciseProgressDTO(
                            a.getId(),
                            a.getTitle(),
                            totalQuestions,
                            attempts.size(),
                            scores,
                            scores.stream().filter(Objects::nonNull).max(Integer::compare).orElse(null),
                            last != null ? last.getScore() : null,
                            last != null ? last.getCompletedAt() : null
                    );
                })
                .toList();

        return new UnitProgressDTO(unit.getId(), unit.getTitle(), status, exercises);
    }

    private Timeline findTimelineAndValidateOwner(UUID timelineId, User teacher) {
        Timeline timeline = timelineRepository.findById(timelineId)
                .orElseThrow(() -> new ResourceNotFoundException("Linha do tempo não encontrada."));
        if (!timeline.getUser().getId().equals(teacher.getId())) {
            throw new UnauthorizedException("Você não possui acesso a esta linha do tempo.");
        }
        return timeline;
    }

}
