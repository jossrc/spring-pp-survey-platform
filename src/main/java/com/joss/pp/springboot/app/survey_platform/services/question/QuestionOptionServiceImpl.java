package com.joss.pp.springboot.app.survey_platform.services.question;

import java.util.List;

import org.springframework.stereotype.Service;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionOptionEntity;
import com.joss.pp.springboot.app.survey_platform.repositories.question.jpa.QuestionOptionRepository;

@Service
public class QuestionOptionServiceImpl implements QuestionOptionService {

    private final QuestionOptionRepository questionOptionRepository;

    public QuestionOptionServiceImpl(QuestionOptionRepository questionOptionRepository) {
        this.questionOptionRepository = questionOptionRepository;
    }

    @Override
    public List<QuestionOptionEntity> findByQuestionId(Long questionId) {
        return questionOptionRepository.findByQuestionId(questionId);
    }

}
