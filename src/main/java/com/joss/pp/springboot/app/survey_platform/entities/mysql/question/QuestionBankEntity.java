package com.joss.pp.springboot.app.survey_platform.entities.mysql.question;

import org.hibernate.annotations.Comment;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.base.BaseEntity;
import com.joss.pp.springboot.app.survey_platform.entities.mysql.constants.EntityConstants;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.EqualsAndHashCode;
import lombok.NoArgsConstructor;

@Data
@EqualsAndHashCode(callSuper = false)
@NoArgsConstructor
@AllArgsConstructor
@Comment(value = "Banco de preguntas reutilizables")
@Entity(name = "QuestionBankEntity")
@Table(name = EntityConstants.TBL_QUESTION_BANK)
public class QuestionBankEntity extends BaseEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false)
    private Long id;

    @Column(name = "name", nullable = false)
    private String name;

    @Column(name = "description", nullable = true, columnDefinition = "TEXT")
    private String description;

}
