package com.joss.pp.springboot.app.survey_platform.entities.mysql.question;

import org.hibernate.annotations.Comment;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.base.BaseEntity;
import com.joss.pp.springboot.app.survey_platform.entities.mysql.constants.EntityConstants;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

@Data
@EqualsAndHashCode(callSuper = false)
@NoArgsConstructor
@AllArgsConstructor
@Comment(value = "Opciones maestras de la pregunta del banco")
@Entity(name = "QuestionOptionEntity")
@Table(name = EntityConstants.TBL_QUESTION_OPTION)
public class QuestionOptionEntity extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "question_id", nullable = false)
    private QuestionEntity question;

    @Column(name = "value", nullable = false, columnDefinition = "LONGTEXT")
    private String value;

    @Column(name = "label", nullable = false)
    private String label;

    @Column(name = "order_index", nullable = false)
    private Integer orderIndex;

    @Column(name = "is_other", nullable = false)
    private Boolean isOther;

    @PrePersist
    protected void onCreate() {
        if (orderIndex == null) {
            orderIndex = 0;
        }
        if (isOther == null) {
            isOther = false;
        }
    }

}
