package project.linhadotempo.models;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Entity
@Table(name = "answers")
public class Answer extends BaseEntity {

    @Column(columnDefinition = "TEXT")
    private String text;

    @Column
    private Boolean isCorrect;

    /** ORDER: lugar certo do bloco. DRAG_BLANKS: número da lacuna (null nos distratores). */
    @Column
    private Integer position;

    @ManyToOne
    @JoinColumn(name = "question_id", nullable = false)
    private Question question;
}