package com.joss.pp.springboot.app.survey_platform.services.question;

import java.util.List;

import org.springframework.stereotype.Service;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionBankEntity;
import com.joss.pp.springboot.app.survey_platform.repositories.question.jpa.QuestionBankRepository;

@Service
public class QuestionBankServiceImpl implements QuestionBankService {

    private final QuestionBankRepository questionBankRepository;

    public QuestionBankServiceImpl(
            QuestionBankRepository questionBankRepository) {
        this.questionBankRepository = questionBankRepository;
    }

    @Override
    public List<QuestionBankEntity> findAll() {
        return questionBankRepository.findAll();
    }

}
