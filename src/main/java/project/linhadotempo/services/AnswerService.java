package project.linhadotempo.services;

import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Service;
import project.linhadotempo.dtos.questions.AlternativeDTO;
import project.linhadotempo.models.Answer;
import project.linhadotempo.models.Question;
import project.linhadotempo.repositories.AnswerRepository;

import java.util.Comparator;
import java.util.List;
import java.util.UUID;

@Service
@RequiredArgsConstructor
public class AnswerService {

    private final AnswerRepository answerRepository;

    public Answer findById(UUID id) {
        return answerRepository.findById(id)
                .orElseThrow(() -> new RuntimeException("Resposta não encontrada"));
    }

    /** Resposta correta principal (a cadastrada primeiro). */
    public Answer findCorrectByQuestion(Question question) {
        List<Answer> correct = findAllCorrectByQuestion(question);
        return correct.isEmpty() ? null : correct.get(0);
    }

    /** Todas as respostas aceitas, da mais antiga para a mais nova (lacuna pode aceitar variações). */
    public List<Answer> findAllCorrectByQuestion(Question question) {
        return question.getAnswers()
                .stream()
                .filter(a -> Boolean.TRUE.equals(a.getIsCorrect()))
                .sorted(Comparator.comparing(Answer::getCreatedDateAt, Comparator.nullsLast(Comparator.naturalOrder())))
                .toList();
    }

    /** ORDER e DRAG_BLANKS: as respostas certas na ordem das posições (o gabarito). */
    public List<Answer> dragKey(Question question) {
        return question.getAnswers()
                .stream()
                .filter(a -> Boolean.TRUE.equals(a.getIsCorrect()) && a.getPosition() != null)
                .sorted(Comparator.comparing(Answer::getPosition))
                .toList();
    }

    /** Gabarito em texto, para mostrar ao aluno: "A → B → C" (ordem) ou "A, B" (lacunas). */
    public String keyText(Question question) {
        String sep = question.getType() == project.linhadotempo.enums.QuestionType.ORDER ? " → " : ", ";
        return String.join(sep, dragKey(question).stream().map(Answer::getText).toList());
    }

    public AlternativeDTO toDTO(Answer answer) {
        return new AlternativeDTO(
                answer.getId(),
                answer.getText()
        );
    }

    public List<AlternativeDTO> toDTOList(List<Answer> answers) {
        return answers.stream()
                .map(this::toDTO)
                .toList();
    }
}