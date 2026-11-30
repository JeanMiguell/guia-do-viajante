package project.linhadotempo.repositories;

import org.springframework.data.jpa.repository.JpaRepository;
import project.linhadotempo.models.JournalEntry;

import java.util.List;
import java.util.Optional;
import java.util.UUID;

public interface JournalEntryRepository extends JpaRepository<JournalEntry, UUID> {

    Optional<JournalEntry> findByUserIdAndHistoryEventId(UUID userId, UUID historyEventId);

    List<JournalEntry> findByUserIdAndHistoryEventTimelineId(UUID userId, UUID timelineId);
}
