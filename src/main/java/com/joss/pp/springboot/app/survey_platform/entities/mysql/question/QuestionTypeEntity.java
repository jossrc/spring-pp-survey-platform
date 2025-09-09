package com.joss.pp.springboot.app.survey_platform.entities.mysql.question;

import org.hibernate.annotations.Comment;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.base.CreatedAtOnlyEntity;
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
@Comment(value = "Tipos de pregunta (SINGLE_CHOICE, MULTI_CHOICE, TEXT_LONG, etc.)")
@Entity(name = "QuestionTypeEntity")
@Table(name = EntityConstants.TBL_QUESTION_TYPE)
public class QuestionTypeEntity extends CreatedAtOnlyEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "id", nullable = false)
    private Integer id;

    @Column(name = "code", nullable = false, unique = true)
    private String code;

    @Column(name = "name", nullable = false)
    private String name;

    @Column(name = "description", nullable = true, columnDefinition = "TEXT")
    private String description;



}
