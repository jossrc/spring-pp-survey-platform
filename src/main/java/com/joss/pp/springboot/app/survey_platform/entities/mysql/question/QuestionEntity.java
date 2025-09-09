package com.joss.pp.springboot.app.survey_platform.entities.mysql.question;

import org.hibernate.annotations.Comment;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.base.BaseEntity;
import com.joss.pp.springboot.app.survey_platform.entities.mysql.constants.EntityConstants;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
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
@Comment(value = "Pregunta base del banco")
@Entity(name = "QuestionEntity")
@Table(name = EntityConstants.TBL_QUESTION)
public class QuestionEntity extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false)
    private Long id;

    @ManyToOne()
    @JoinColumn(name = "question_bank_id", nullable = false)
    private QuestionBankEntity questionBank;

    @Column(name = "code", nullable = true)
    private String code;

    @Column(name = "value_text", nullable = false, columnDefinition = "LONGTEXT")
    private String valueText;

    @Column(name = "help_text", nullable = true, columnDefinition = "LONGTEXT")
    private String helpText;

    @ManyToOne()
    @JoinColumn(name = "question_type_id", nullable = false)
    private QuestionTypeEntity questionType;

    @Column(name = "is_required", nullable = false)
    private Boolean isRequired;

    @Column(name = "randomize_options", nullable = false)
    private Boolean randomizeOptions;

    @Column(name = "validation_rules", nullable = true, columnDefinition = "JSON")
    private String validationRules;

    @PrePersist
    protected void onCreate() {
        if (isRequired == null) {
            isRequired = false;
        }
        if (randomizeOptions == null) {
            randomizeOptions = false;
        }
    }

}
