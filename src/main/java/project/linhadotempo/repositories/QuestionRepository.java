package project.linhadotempo.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import project.linhadotempo.models.Question;

import java.util.List;
import java.util.UUID;

public interface QuestionRepository extends JpaRepository<Question, UUID> {

    List<Question> findByActivityId(UUID activityId);

    /** Questões na ordem em que foram criadas (a mesma ordem sempre, para o aluno retomar de onde parou). */
    List<Question> findByActivityIdOrderByCreatedDateAtAscIdAsc(UUID activityId);

    @Query("""
    SELECT COUNT(q)
    FROM Question q
    JOIN q.activity a
    WHERE a.unit.id = :unitId
    """)
    int countByUnitId(UUID unitId);
}