package com.joss.pp.springboot.app.survey_platform.controllers.rest.question;

import com.joss.pp.springboot.app.survey_platform.controllers.constants.ApiConstants;
import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionEntity;
import com.joss.pp.springboot.app.survey_platform.services.question.QuestionService;

import java.util.List;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping(ApiConstants.API_QUESTION)
public class QuestionController {

    private final QuestionService questionService;

    public QuestionController(QuestionService questionService) {
        this.questionService = questionService;
    }

    @GetMapping("/bank/{id}")
    public ResponseEntity<?> getQuestionsByBankId(@PathVariable Long id) {
        List<QuestionEntity> questions = questionService.findByQuestionBankId(id);
        return ResponseEntity.ok(questions);
    }

}
