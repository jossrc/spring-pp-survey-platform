package com.joss.pp.springboot.app.survey_platform.services.question;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionTypeEntity;
import com.joss.pp.springboot.app.survey_platform.repositories.question.jpa.QuestionTypeRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class QuestionTypeServiceImpl implements QuestionTypeService {

    private final QuestionTypeRepository questionTypeRepository;

    public QuestionTypeServiceImpl(QuestionTypeRepository questionTypeRepository) {
        this.questionTypeRepository = questionTypeRepository;
    }

    @Override
    public List<QuestionTypeEntity> findAll() {
        return questionTypeRepository.findAll();
    }
}
