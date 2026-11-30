package project.linhadotempo.dtos.fullTimeline;

import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.util.UUID;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class UnitContentFullDTO {

    private UUID id;

    private String title;

    private String content;

    private String imageUrl;

    private String imageCaption;

    private Integer pageOrder;

    private String hint;

    private String layout;
}
