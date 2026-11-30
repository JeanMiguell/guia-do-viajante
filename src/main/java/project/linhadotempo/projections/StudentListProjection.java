package project.linhadotempo.projections;

import java.util.UUID;

public interface StudentListProjection {

    UUID getId();
    String getName();
    String getEmail();
    String getAvatar();
    Boolean getAlreadyInvited();
    /** Aceitou o convite: já está na linha do tempo. */
    Boolean getAlreadyJoined();
}
