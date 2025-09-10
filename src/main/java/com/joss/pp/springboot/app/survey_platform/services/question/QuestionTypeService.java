package com.joss.pp.springboot.app.survey_platform.services.question;

import java.util.List;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionTypeEntity;

public interface QuestionTypeService {

    public List<QuestionTypeEntity> findAll();

}
