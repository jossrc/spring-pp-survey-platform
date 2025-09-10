package com.joss.pp.springboot.app.survey_platform.services.question;

import java.util.List;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionEntity;

public interface QuestionService {

    public List<QuestionEntity> findByQuestionBankId(Long questionBankId);

}
