package com.acg.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.io.Serializable;
import java.time.LocalDateTime;

@Data
@TableName("video")
public class Video implements Serializable {
    @TableId(type = IdType.AUTO)
    private Long id;

    private String title;

    private String coverUrl;

    private String videoUrl;

    private String description;

    private Long categoryId;

    private Integer year;

    private String tags;

    private Long viewCount;

    private Long likeCount;

    private Long favoriteCount;

    private Integer duration;

    private Integer status;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createdAt;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updatedAt;

    @TableLogic
    private Integer deleted;
}
