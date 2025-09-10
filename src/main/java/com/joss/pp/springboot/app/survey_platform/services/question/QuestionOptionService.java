package com.joss.pp.springboot.app.survey_platform.services.question;

import java.util.List;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionOptionEntity;

public interface QuestionOptionService {

    public List<QuestionOptionEntity> findByQuestionId(Long questionId);

}
