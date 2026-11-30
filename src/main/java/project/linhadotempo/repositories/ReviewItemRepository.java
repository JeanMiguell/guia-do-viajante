package project.linhadotempo.repositories;

import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import project.linhadotempo.models.ReviewItem;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface ReviewItemRepository extends JpaRepository<ReviewItem, UUID> {

    Optional<ReviewItem> findByUserIdAndQuestionId(UUID userId, UUID questionId);

    String IN_TIMELINE = """
        FROM ReviewItem r
        JOIN r.question q
        JOIN q.activity a
        LEFT JOIN a.unit u
        LEFT JOIN u.historyEvent ue
        LEFT JOIN a.historyEvent ae
        WHERE r.user.id = :userId
        AND (ue.timeline.id = :timelineId OR ae.timeline.id = :timelineId)
        """;

    /** Pendentes: as revisadas há mais tempo (ou nunca revisadas) primeiro. */
    @Query("SELECT r " + IN_TIMELINE + " AND r.mastered = false ORDER BY r.lastReviewedAt ASC NULLS FIRST, r.createdDateAt ASC")
    List<ReviewItem> findPending(UUID userId, UUID timelineId, Pageable pageable);

    @Query("SELECT COUNT(r) " + IN_TIMELINE + " AND r.mastered = false")
    long countPending(UUID userId, UUID timelineId);

    @Query("SELECT COUNT(r) " + IN_TIMELINE + " AND r.mastered = true")
    long countMastered(UUID userId, UUID timelineId);
}
