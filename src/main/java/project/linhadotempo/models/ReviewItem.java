package project.linhadotempo.models;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.OnDelete;
import org.hibernate.annotations.OnDeleteAction;

import java.time.LocalDateTime;

/** Questão que o aluno errou e que volta na revisão até ele acertar duas vezes seguidas. */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "review_items")
public class ReviewItem extends BaseEntity {

    @ManyToOne
    @JoinColumn(name = "user_id", nullable = false)
    @OnDelete(action = OnDeleteAction.CASCADE)
    private User user;

    @ManyToOne
    @JoinColumn(name = "question_id", nullable = false)
    @OnDelete(action = OnDeleteAction.CASCADE)
    private Question question;

    @Column(name = "correct_streak", nullable = false)
    private int correctStreak;

    @Column(name = "times_wrong", nullable = false)
    private int timesWrong;

    @Column(nullable = false)
    private boolean mastered;

    @Column(name = "last_reviewed_at")
    private LocalDateTime lastReviewedAt;
}
