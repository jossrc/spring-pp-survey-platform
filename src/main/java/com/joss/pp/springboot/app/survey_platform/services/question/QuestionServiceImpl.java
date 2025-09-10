package com.joss.pp.springboot.app.survey_platform.services.question;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionEntity;
import com.joss.pp.springboot.app.survey_platform.repositories.question.jpa.QuestionRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class QuestionServiceImpl implements QuestionService {

    private final QuestionRepository questionRepository;

    public QuestionServiceImpl(QuestionRepository questionRepository) {
        this.questionRepository = questionRepository;
    }

    @Override
    public List<QuestionEntity> findByQuestionBankId(Long questionBankId) {
        return questionRepository.findByQuestionBankId(questionBankId);
    }
}
