package project.linhadotempo.models;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.hibernate.annotations.OnDelete;
import org.hibernate.annotations.OnDeleteAction;

/** Palavra do Dicionário do viajante de uma linha do tempo. */
@Getter
@Setter
@NoArgsConstructor
@Entity
@Table(name = "glossary_terms")
public class GlossaryTerm extends BaseEntity {

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "timeline_id", nullable = false)
    @OnDelete(action = OnDeleteAction.CASCADE)
    private Timeline timeline;

    @Column(nullable = false, length = 100)
    private String term;

    @Column(nullable = false, length = 500)
    private String definition;
}
