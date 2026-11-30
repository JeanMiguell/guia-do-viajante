package project.linhadotempo.controllers;

import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import project.linhadotempo.dtos.questions.AnswerRequestDTO;
import project.linhadotempo.dtos.review.ReviewAnswerResultDTO;
import project.linhadotempo.dtos.review.ReviewSessionDTO;
import project.linhadotempo.services.ReviewService;

import java.util.UUID;

@RestController
@RequestMapping("/api/review")
@RequiredArgsConstructor
@Tag(name = "Revisão", description = "Questões erradas que voltam para o aluno revisar.")
public class ReviewController {

    private final ReviewService reviewService;

    @GetMapping("/timeline/{timelineId}")
    @Operation(summary = "Rodada de revisão do aluno logado (até 5 questões) e totais.")
    public ReviewSessionDTO getSession(@PathVariable UUID timelineId) {
        return reviewService.getSession(timelineId);
    }

    @PostMapping("/questions/{questionId}/answer")
    @Operation(summary = "Responder uma questão da revisão. Não altera a nota dos exercícios.")
    public ReviewAnswerResultDTO answer(@PathVariable UUID questionId, @RequestBody AnswerRequestDTO request) {
        return reviewService.answer(questionId, request);
    }
}
