package com.joss.pp.springboot.app.survey_platform.controllers.rest.question;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionTypeEntity;
import com.joss.pp.springboot.app.survey_platform.services.question.QuestionTypeService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import com.joss.pp.springboot.app.survey_platform.controllers.constants.ApiConstants;
import org.springframework.web.bind.annotation.GetMapping;
import java.util.List;


@RestController
@RequestMapping(ApiConstants.API_QUESTION_TYPE)
public class QuestionTypeController {

    private final QuestionTypeService questionTypeService;

    public QuestionTypeController(QuestionTypeService questionTypeService) {
        this.questionTypeService = questionTypeService;
    }

    @GetMapping
    public ResponseEntity<?> getQuestionTypes() {
        List<QuestionTypeEntity> questionTypes = questionTypeService.findAll();
        return ResponseEntity.ok(questionTypes);
    }
    
}
