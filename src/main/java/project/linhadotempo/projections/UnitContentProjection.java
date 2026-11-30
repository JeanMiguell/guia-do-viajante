package project.linhadotempo.projections;

import java.util.UUID;

public interface UnitContentProjection {

    UUID getId();
    String getTitle();
    String getContent();
    String getImageUrl();
    String getImageCaption();
    Integer getPageOrder();
    String getHint();
    String getLayout();
}
