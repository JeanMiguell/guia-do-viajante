package project.linhadotempo.services;

import java.time.Clock;

import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import project.linhadotempo.dtos.ActivityProgressDTO;
import project.linhadotempo.dtos.AnswerResponseDTO;
import project.linhadotempo.dtos.GenericResponseDTO;
import project.linhadotempo.dtos.fullQuestions.*;
import project.linhadotempo.dtos.timeline.TimelineEvaluationDTO;
import project.linhadotempo.dtos.questions.ActivityDTO;
import project.linhadotempo.dtos.questions.ActivityResultResponseDTO;
import project.linhadotempo.dtos.questions.AlternativeDTO;
import project.linhadotempo.dtos.questions.AnswerRequestDTO;
import project.linhadotempo.dtos.questions.QuestionDTO;
import project.linhadotempo.enums.ActivityType;
import project.linhadotempo.enums.QuestionType;
import project.linhadotempo.exceptions.BadRequestException;
import project.linhadotempo.exceptions.ConflictException;
import project.linhadotempo.exceptions.ResourceNotFoundException;
import project.linhadotempo.exceptions.UnauthorizedException;
import project.linhadotempo.mappers.ActivityMapper;
import project.linhadotempo.models.*;
import project.linhadotempo.models.HistoryEvent;
import project.linhadotempo.models.Timeline;
import project.linhadotempo.projections.TimelineEvaluationProjection;
import project.linhadotempo.repositories.ActivityRepository;
import project.linhadotempo.repositories.UserTimelineRepository;
import project.linhadotempo.utils.ActivityUnitOfWork;
import project.linhadotempo.utils.CurrentUserProvider;
import project.linhadotempo.utils.TextNormalizer;

import java.time.LocalDateTime;
import java.util.*;

@Service
@RequiredArgsConstructor
public class ActivityService {

    private final QuestionService questionService;
    private final Clock clock;
    private final ActivityMapper activityMapper;
    private final AnswerService answerService;
    private final UserAnswerService userAnswerService;
    private final ActivityResultService activityResultService;
    private final CurrentUserProvider currentUserProvider;
    private final ActivityQueryService activityQueryService;
    private final UserUnitProgressService userUnitProgressService;
    private final ActivityRepository activityRepository;
    private final UnitService unitService;
    private final ActivityUnitOfWork activityUnitOfWork;
    private final UserTimelineRepository userTimelineRepository;

    public Page<ActivityFullDTO> findActivitiesByTimeline(
            UUID timelineId,
            ActivityType type,
            Pageable pageable
    ) {
        Page<Activity> page = type != null
                ? activityRepository.findActivitiesByTimelineAndType(timelineId, type, pageable)
                : activityRepository.findActivitiesByTimeline(timelineId, pageable);

        return page.map(this::mapToFullDTO);
    }

    @Transactional
    public List<GenericResponseDTO> createFullActivitiesBatch(List<ActivityFullCreateDTO> dtos) {
        return dtos.stream()
                .map(this::createFullActivity)
                .toList();
    }

    @Transactional
    public GenericResponseDTO createFullActivity(
            ActivityFullCreateDTO dto
    ) {

        User user =
                currentUserProvider.getAuthenticatedUser();

        Activity activity =
                new Activity();

        activity.setTitle(dto.getTitle());

        activity.setType(dto.getType());

        activity.setMinimumScore(
                dto.getMinimumScore()
        );

        if (dto.getType() == ActivityType.FIXATION) {

            Unit unit =
                    activityUnitOfWork.unitRepository()
                            .findById(dto.getUnitId())
                            .orElseThrow(() ->
                                    new ResourceNotFoundException(
                                            "Não há unidade encontrada com o ID fornecido."
                                    )
                            );

            validateTimelineAccess(
                    unit.getHistoryEvent()
                            .getTimeline(),
                    user
            );

            activity.setUnit(unit);

        } else {

            HistoryEvent historyEvent =
                    activityUnitOfWork.historyEventRepository()
                            .findById(dto.getHistoryEventId())
                            .orElseThrow(() ->
                                    new ResourceNotFoundException(
                                            "Não há evento encontrado com o ID fornecido."
                                    )
                            );

            validateTimelineAccess(
                    historyEvent.getTimeline(),
                    user
            );

            activity.setHistoryEvent(
                    historyEvent
            );
        }

        activityUnitOfWork.activityRepository()
                .save(activity);

        for (QuestionCreateDTO questionDTO :
                dto.getQuestions()) {

            Question question =
                    new Question();

            question.setStatement(
                    questionDTO.getStatement()
            );

            question.setHint(blankToNull(questionDTO.getHint()));
            question.setExplanation(blankToNull(questionDTO.getExplanation()));

            question.setType(
                    questionDTO.getType()
            );

            question.setActivity(activity);

            activityUnitOfWork.questionRepository()
                    .save(question);

            for (AnswerCreateDTO answerDTO :
                    questionDTO.getAnswers()) {

                Answer answer =
                        new Answer();

                answer.setText(
                        answerDTO.getText()
                );

                answer.setIsCorrect(
                        answerDTO.getIsCorrect()
                );

                answer.setPosition(answerDTO.getPosition());

                answer.setQuestion(question);

                activityUnitOfWork.answerRepository()
                        .save(answer);
            }
        }

        return new GenericResponseDTO(
                "Atividade cadastrada com sucesso!",
                activity.getId()
        );
    }

    public Page<TimelineEvaluationDTO> getEvaluationsByTimeline(
            UUID timelineId,
            Pageable pageable,
            User user
    ) {

        Page<TimelineEvaluationProjection> page =
                activityRepository.findEvaluationsByTimeline(timelineId, pageable);

        return page.map(projection -> {

            boolean available = isEventCompleted(
                    projection.getEventId(),
                    user
            );

            Optional<ActivityResult> existingResult =
                    activityResultService.findByUserAndActivity(
                            user.getId(),
                            projection.getActivityId()
                    );

            return activityMapper.toDTO(projection, available, existingResult);
        });
    }

    /**
     * Acrescenta questões a uma atividade sem mexer nas que já existem
     * (as respostas dos alunos continuam ligadas a elas). Usado pela atualização por planilha.
     */
    @Transactional
    public GenericResponseDTO appendQuestions(UUID activityId, List<QuestionCreateDTO> questions) {

        User user = currentUserProvider.getAuthenticatedUser();

        Activity activity = activityUnitOfWork.activityRepository()
                .findById(activityId)
                .orElseThrow(() -> new ResourceNotFoundException(
                        "Não há atividade encontrada com o ID fornecido."
                ));

        Timeline timeline = activity.getUnit() != null
                ? activity.getUnit().getHistoryEvent().getTimeline()
                : activity.getHistoryEvent().getTimeline();
        validateTimelineAccess(timeline, user);

        if (questions == null || questions.isEmpty()) {
            throw new BadRequestException("Envie pelo menos uma questão.");
        }

        for (QuestionCreateDTO questionDTO : questions) {
            Question question = new Question();
            question.setStatement(questionDTO.getStatement());
            question.setHint(blankToNull(questionDTO.getHint()));
            question.setExplanation(blankToNull(questionDTO.getExplanation()));
            question.setType(questionDTO.getType());
            question.setActivity(activity);
            activityUnitOfWork.questionRepository().save(question);

            for (AnswerCreateDTO answerDTO : questionDTO.getAnswers()) {
                Answer answer = new Answer();
                answer.setText(answerDTO.getText());
                answer.setIsCorrect(answerDTO.getIsCorrect());
                answer.setPosition(answerDTO.getPosition());
                answer.setQuestion(question);
                activityUnitOfWork.answerRepository().save(answer);
            }
        }

        return new GenericResponseDTO("Questões adicionadas com sucesso!", activity.getId());
    }

    @Transactional
    public GenericResponseDTO updateFullActivity(
            UUID activityId,
            ActivityFullCreateDTO dto
    ) {

        User user =
                currentUserProvider.getAuthenticatedUser();

        Activity activity =
                activityUnitOfWork.activityRepository()
                        .findById(activityId)
                        .orElseThrow(() ->
                                new ResourceNotFoundException(
                                        "Não há atividade encontrada com o ID fornecido."
                                )
                        );

        if (dto.getType() == ActivityType.FIXATION) {

            Unit unit =
                    activityUnitOfWork.unitRepository()
                            .findById(dto.getUnitId())
                            .orElseThrow(() ->
                                    new ResourceNotFoundException(
                                            "Não há unidade encontrada com o ID fornecido."
                                    )
                            );

            validateTimelineAccess(
                    unit.getHistoryEvent()
                            .getTimeline(),
                    user
            );

            activity.setUnit(unit);

            activity.setHistoryEvent(null);

        } else {

            HistoryEvent historyEvent =
                    activityUnitOfWork.historyEventRepository()
                            .findById(dto.getHistoryEventId())
                            .orElseThrow(() ->
                                    new ResourceNotFoundException(
                                            "Não há evento encontrado com o ID fornecido."
                                    )
                            );

            validateTimelineAccess(
                    historyEvent.getTimeline(),
                    user
            );

            activity.setHistoryEvent(
                    historyEvent
            );

            activity.setUnit(null);
        }

        activity.setTitle(
                dto.getTitle()
        );

        activity.setType(
                dto.getType()
        );

        activity.setMinimumScore(
                dto.getMinimumScore()
        );

        List<Question> oldQuestions =
                activityUnitOfWork.questionRepository()
                        .findByActivityId(activity.getId());

        activityUnitOfWork.answerRepository()
                .deleteAllByQuestionIn(oldQuestions);

        activityUnitOfWork.questionRepository()
                .deleteAll(oldQuestions);

        for (QuestionCreateDTO questionDTO :
                dto.getQuestions()) {

            Question question =
                    new Question();

            question.setStatement(
                    questionDTO.getStatement()
            );

            question.setHint(blankToNull(questionDTO.getHint()));
            question.setExplanation(blankToNull(questionDTO.getExplanation()));

            question.setType(
                    questionDTO.getType()
            );

            question.setActivity(activity);

            activityUnitOfWork.questionRepository()
                    .save(question);

            for (AnswerCreateDTO answerDTO :
                    questionDTO.getAnswers()) {

                Answer answer =
                        new Answer();

                answer.setText(
                        answerDTO.getText()
                );

                answer.setIsCorrect(
                        answerDTO.getIsCorrect()
                );

                answer.setPosition(answerDTO.getPosition());

                answer.setQuestion(question);

                activityUnitOfWork.answerRepository()
                        .save(answer);
            }
        }

        activityUnitOfWork.activityRepository()
                .save(activity);

        return new GenericResponseDTO(
                "As atividades foram atualizadas com sucesso!",
                activity.getId()
        );
    }

    /**
     * Marca as questões já respondidas na tentativa atual, para o aluno retomar de onde parou.
     * A tentativa atual são as respostas gravadas depois do último resultado finalizado
     * (exercícios podem ser refeitos; respostas antigas não contam).
     */
    private void markAnsweredInCurrentAttempt(List<QuestionDTO> questions, UUID userId, UUID activityId) {
        Optional<java.time.Instant> lastFinish = activityResultService.findLatestByUserAndActivity(userId, activityId)
                .map(r -> r.getCompletedAt().atZone(clock.getZone()).toInstant());

        Map<UUID, UserAnswer> current = new HashMap<>();
        for (UserAnswer ua : userAnswerService.findByUserAndActivity(userId, activityId)) {
            if (lastFinish.isEmpty() || (ua.getUpdatedDateAt() != null && ua.getUpdatedDateAt().isAfter(lastFinish.get()))) {
                current.put(ua.getQuestion().getId(), ua);
            }
        }

        fillAnswers(questions, current);
    }

    /**
     * Para cada questão respondida, preenche a resposta do aluno, a correta e a explicação.
     * Questões sem resposta ficam como estão (sem revelar o gabarito).
     */
    private void fillAnswers(List<QuestionDTO> questions, Map<UUID, UserAnswer> answersByQuestion) {
        questions.forEach(q -> {
            UserAnswer ua = answersByQuestion.get(q.getId());
            if (ua == null) return;
            q.setAnswered(true);
            q.setAnsweredCorrectly(Boolean.TRUE.equals(ua.getIsCorrect()));

            Question question = ua.getQuestion();
            Answer correct = answerService.findCorrectByQuestion(question);
            q.setSelectedAnswerId(ua.getAnswer() != null ? ua.getAnswer().getId() : null);
            q.setCorrectAlternativeId(correct != null ? correct.getId() : null);
            boolean drag = question.getType() == QuestionType.ORDER || question.getType() == QuestionType.DRAG_BLANKS;
            q.setCorrectAnswerText(drag ? answerService.keyText(question) : correct != null ? correct.getText() : null);
            q.setExplanation(question.getExplanation());
        });
    }

    /**
     * Revisão de um exercício já feito, a partir da tela de progresso: mostra a última
     * resposta do aluno em cada questão, a resposta correta e a explicação.
     */
    @Transactional(readOnly = true)
    public ActivityDTO getReview(UUID activityId) {
        User user = currentUserProvider.getAuthenticatedUser();
        Activity activity = activityQueryService.findById(activityId);

        List<QuestionDTO> questions = questionService.findQuestionDTOsByActivity(activityId);

        Map<UUID, UserAnswer> latest = new HashMap<>();
        for (UserAnswer ua : userAnswerService.findByUserAndActivity(user.getId(), activityId)) {
            latest.merge(ua.getQuestion().getId(), ua, (a, b) ->
                    b.getUpdatedDateAt() != null && (a.getUpdatedDateAt() == null || b.getUpdatedDateAt().isAfter(a.getUpdatedDateAt())) ? b : a);
        }
        fillAnswers(questions, latest);

        ActivityDTO dto = new ActivityDTO();
        dto.setId(activity.getId());
        dto.setTitle(activity.getTitle());
        dto.setType(activity.getType().name());
        fillContext(dto, activity);
        dto.setQuestions(questions);
        dto.setAlreadyCompleted(activityResultService.findLatestByUserAndActivity(user.getId(), activityId).isPresent());
        return dto;
    }

    /** Unidade, evento e nota mínima: contexto exibido na tela do exercício. */
    private static void fillContext(ActivityDTO dto, Activity activity) {
        Unit unit = activity.getUnit();
        HistoryEvent event = activity.getHistoryEvent();
        if (event == null && unit != null) {
            event = unit.getHistoryEvent();
        }
        dto.setUnitTitle(unit != null ? unit.getTitle() : null);
        dto.setEventTitle(event != null ? event.getName() : null);
        dto.setMinimumScore(activity.getMinimumScore());
    }

    private static String blankToNull(String value) {
        return value == null || value.isBlank() ? null : value.trim();
    }

    private boolean isEventCompleted(UUID eventId, User user) {

        List<Unit> units = unitService.findByEvent(eventId);

        Map<UUID, UserUnitProgress> progressMap =
                userUnitProgressService.getProgressMapByEvent(user.getId(), eventId);

        return units.stream()
                .allMatch(unit ->
                        progressMap.containsKey(unit.getId()) &&
                                Boolean.TRUE.equals(
                                        progressMap.get(unit.getId()).getCompleted()
                                )
                );
    }

    @Transactional(readOnly = true)
    public ActivityDTO getActivity(UUID activityId) {
        User user = currentUserProvider.getAuthenticatedUser();
        Activity activity = activityQueryService.findById(activityId);

        if (activity.getType() == ActivityType.ASSESSMENT) {
            Optional<ActivityResult> existing = activityResultService
                    .findByUserAndActivity(user.getId(), activityId);
            if (existing.isPresent()) {
                ActivityResult r = existing.get();
                ActivityResultResponseDTO prev = new ActivityResultResponseDTO(
                        r.getScore(), r.getTotalQuestions(), r.getCorrectAnswers(), r.getApproved()
                );
                ActivityDTO dto = new ActivityDTO();
                dto.setId(activity.getId());
                dto.setTitle(activity.getTitle());
                dto.setType(activity.getType().name());
                fillContext(dto, activity);
                dto.setQuestions(List.of());
                dto.setAlreadyCompleted(true);
                dto.setPreviousResult(prev);
                return dto;
            }
        }

        List<QuestionDTO> questions = questionService.findQuestionDTOsByActivity(activityId);
        markAnsweredInCurrentAttempt(questions, user.getId(), activityId);

        questions.forEach(question -> {
            if (question.getAlternatives() != null) {
                List<AlternativeDTO> shuffled = new ArrayList<>(question.getAlternatives());
                Collections.shuffle(shuffled);
                question.setAlternatives(shuffled);
            }
        });

        ActivityDTO dto = new ActivityDTO();
        dto.setId(activity.getId());
        dto.setTitle(activity.getTitle());
        dto.setType(activity.getType().name());
        fillContext(dto, activity);
        dto.setQuestions(questions);
        dto.setAlreadyCompleted(false);
        dto.setPreviousResult(null);
        return dto;
    }

    public List<ActivityDTO> getActivitiesByUnit(UUID unitId) {

        List<Activity> activities = activityQueryService.findByUnit(unitId);

        return activities.stream()
                .map(this::toDTO)
                .toList();
    }

    public List<ActivityDTO> getActivitiesByEvent(UUID eventId) {

        List<Activity> activities = activityQueryService.findByEvent(eventId);

        return activities.stream()
                .map(this::toDTO)
                .toList();
    }

    private ActivityDTO toDTO(Activity activity) {
        ActivityDTO dto = new ActivityDTO();
        dto.setId(activity.getId());
        dto.setTitle(activity.getTitle());
        dto.setType(activity.getType().name());
        fillContext(dto, activity);
        dto.setQuestions(List.of());
        return dto;
    }

    @Transactional
    public AnswerResponseDTO answerQuestion(AnswerRequestDTO request) {

        User user = currentUserProvider.getAuthenticatedUser();

        Question question = questionService.findById(request.getQuestionId());

        Activity activity = question.getActivity();
        if (activity.getType() == ActivityType.ASSESSMENT) {
            activityResultService.findByUserAndActivity(user.getId(), activity.getId())
                    .ifPresent(r -> { throw new ConflictException("Esta avaliação já foi realizada."); });
            if (activity.getHistoryEvent() != null && !isEventCompleted(activity.getHistoryEvent().getId(), user)) {
                throw new UnauthorizedException("Complete todas as unidades do evento antes de realizar esta avaliação.");
            }
        }

        if (question.getType() == QuestionType.FILL_IN_THE_BLANK) {
            List<Answer> accepted = answerService.findAllCorrectByQuestion(question);
            Answer correct = accepted.isEmpty() ? null : accepted.get(0);
            String correctText = correct != null ? correct.getText() : "";
            Answer matched = accepted.stream()
                    .filter(a -> TextNormalizer.equivalent(a.getText(), request.getTypedAnswer()))
                    .findFirst()
                    .orElse(null);
            boolean isCorrect = matched != null;
            userAnswerService.saveAnswer(user, question, isCorrect ? matched : correct, isCorrect);
            return new AnswerResponseDTO(question.getId(), isCorrect, null, correctText, question.getExplanation(), List.of());
        }

        if (question.getType() == QuestionType.ORDER || question.getType() == QuestionType.DRAG_BLANKS) {
            List<Answer> key = answerService.dragKey(question);
            List<UUID> sent = request.getOrderedAnswerIds() == null ? List.of() : request.getOrderedAnswerIds();
            if (key.isEmpty()) {
                throw new BadRequestException("Esta questão está sem gabarito. Avise o professor.");
            }
            if (sent.size() != key.size()) {
                throw new BadRequestException(question.getType() == QuestionType.ORDER
                        ? "Coloque todos os blocos na ordem."
                        : "Preencha todas as lacunas.");
            }
            Map<UUID, Answer> byId = new HashMap<>();
            question.getAnswers().forEach(a -> byId.put(a.getId(), a));
            boolean isCorrect = true;
            for (int i = 0; i < key.size(); i++) {
                Answer chosen = byId.get(sent.get(i));
                if (chosen == null) {
                    throw new BadRequestException("Resposta não pertence à pergunta.");
                }
                // Compara pelo texto: dois blocos iguais podem trocar de lugar sem errar.
                if (!TextNormalizer.equivalent(chosen.getText(), key.get(i).getText())) {
                    isCorrect = false;
                }
            }
            userAnswerService.saveAnswer(user, question, null, isCorrect);
            return new AnswerResponseDTO(question.getId(), isCorrect, null, answerService.keyText(question), question.getExplanation(), List.of());
        }

        if (question.getType() == QuestionType.ASSOCIATION) {
            // Associação é apenas para leitura no app: registrar como respondida para não travar o finish.
            userAnswerService.saveAnswer(user, question, null, true);
            return new AnswerResponseDTO(question.getId(), true, null, null, question.getExplanation(), List.of());
        }

        if (request.getSelectedAlternativeId() == null) {
            throw new BadRequestException("Selecione uma alternativa.");
        }

        Answer selected = answerService.findById(request.getSelectedAlternativeId());

        if (!selected.getQuestion().getId().equals(question.getId())) {
            throw new BadRequestException("Resposta não pertence à pergunta.");
        }

        boolean isCorrect = Boolean.TRUE.equals(selected.getIsCorrect());

        userAnswerService.saveAnswer(user, question, selected, isCorrect);

        Answer correct = answerService.findCorrectByQuestion(question);

        return new AnswerResponseDTO(
                question.getId(),
                isCorrect,
                correct != null ? correct.getId() : null,
                correct != null ? correct.getText() : null,
                question.getExplanation(),
                List.of()
        );
    }

    @Transactional
    public ActivityResultResponseDTO finishActivity(UUID activityId) {

        User user = currentUserProvider.getAuthenticatedUser();

        Activity activity = activityQueryService.findById(activityId);

        Timeline timeline = activity.getUnit() != null
                ? activity.getUnit().getHistoryEvent().getTimeline()
                : activity.getHistoryEvent() != null
                ? activity.getHistoryEvent().getTimeline()
                : null;

        if (timeline != null && !timeline.getUser().getId().equals(user.getId())) {
            boolean enrolled = userTimelineRepository
                    .existsByUserIdAndTimelineId(user.getId(), timeline.getId());
            if (!enrolled) {
                throw new UnauthorizedException("Você não está matriculado nesta linha do tempo.");
            }
        }

        if (activity.getType() == ActivityType.ASSESSMENT) {
            activityResultService.findByUserAndActivity(user.getId(), activityId)
                    .ifPresent(r -> { throw new RuntimeException("Esta avaliação já foi realizada."); });
            if (activity.getHistoryEvent() != null && !isEventCompleted(activity.getHistoryEvent().getId(), user)) {
                throw new UnauthorizedException("Complete todas as unidades do evento antes de realizar esta avaliação.");
            }
        }

        List<Question> questions = questionService.findByActivity(activityId);
        List<UserAnswer> answers = userAnswerService.findByUserAndActivity(user.getId(), activityId);

        if (answers.size() < questions.size()) {
            throw new RuntimeException("Nem todas as questões foram respondidas");
        }

        int total = questions.size();
        int correct = (int) answers.stream()
                .filter(UserAnswer::getIsCorrect)
                .count();

        int score = (int) ((correct * 100.0) / total);

        boolean approved = activity.getMinimumScore() == null
                || score >= activity.getMinimumScore();

        if (activity.getUnit() != null) {
            userUnitProgressService.markUnitAsCompleted(user, activity.getUnit());
        }

        activityResultService.saveResult(
                user,
                activity,
                score,
                total,
                correct,
                approved,
                LocalDateTime.now(clock)
        );

        return new ActivityResultResponseDTO(
                score,
                total,
                correct,
                approved
        );
    }

    @Transactional(readOnly = true)
    public ActivityProgressDTO getProgress(UUID activityId) {
        User user = currentUserProvider.getAuthenticatedUser();

        List<Question> questions = questionService.findByActivity(activityId);
        List<UserAnswer> answers = userAnswerService.findByUserAndActivity(user.getId(), activityId);

        int totalQuestions = questions.size();
        int answeredQuestions = answers.size();

        double percentage = totalQuestions == 0
                ? 0.0
                : (answeredQuestions * 100.0) / totalQuestions;

        return new ActivityProgressDTO(
                totalQuestions,
                answeredQuestions,
                percentage
        );
    }

    private ActivityFullDTO mapToFullDTO(
            Activity activity
    ) {

        ActivityFullDTO dto =
                new ActivityFullDTO();

        dto.setId(activity.getId());
        dto.setTitle(activity.getTitle());
        dto.setType(activity.getType());
        dto.setMinimumScore(activity.getMinimumScore());

        if (activity.getUnit() != null) {
            dto.setUnitId(
                    activity.getUnit().getId()
            );
        }

        if (activity.getHistoryEvent() != null) {
            dto.setHistoryEventId(
                    activity.getHistoryEvent().getId()
            );
        }

        List<QuestionFullDTO> questions =
                activity.getQuestions()
                        .stream()
                        .map(question -> {

                            QuestionFullDTO questionDTO =
                                    new QuestionFullDTO();

                            questionDTO.setId(
                                    question.getId()
                            );

                            questionDTO.setStatement(
                                    question.getStatement()
                            );

                            questionDTO.setHint(question.getHint());
                            questionDTO.setExplanation(question.getExplanation());

                            questionDTO.setType(
                                    question.getType()
                            );

                            List<AnswerFullDTO> answers =
                                    question.getAnswers()
                                            .stream()
                                            .map(answer -> {

                                                AnswerFullDTO answerDTO =
                                                        new AnswerFullDTO();

                                                answerDTO.setId(
                                                        answer.getId()
                                                );

                                                answerDTO.setText(
                                                        answer.getText()
                                                );

                                                answerDTO.setIsCorrect(
                                                        answer.getIsCorrect()
                                                );

                                                answerDTO.setPosition(
                                                        answer.getPosition()
                                                );

                                                return answerDTO;

                                            })
                                            .toList();

                            questionDTO.setAnswers(
                                    answers
                            );

                            return questionDTO;

                        })
                        .toList();

        dto.setQuestions(
                questions
        );

        return dto;
    }

    private void validateTimelineAccess(
            Timeline timeline,
            User user
    ) {

        if (!timeline.getUser()
                .getId()
                .equals(user.getId())) {

            throw new UnauthorizedException(
                    "Sem permissão para editar essa entidade."
            );
        }
    }
}