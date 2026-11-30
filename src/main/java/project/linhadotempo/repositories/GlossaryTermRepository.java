package project.linhadotempo.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import project.linhadotempo.models.GlossaryTerm;

import java.util.List;
import java.util.UUID;

public interface GlossaryTermRepository extends JpaRepository<GlossaryTerm, UUID> {

    List<GlossaryTerm> findByTimelineId(UUID timelineId);

    boolean existsByTimelineIdAndTermIgnoreCase(UUID timelineId, String term);

    boolean existsByTimelineIdAndTermIgnoreCaseAndIdNot(UUID timelineId, String term, UUID id);
}
