package com.joss.pp.springboot.app.survey_platform.controllers.rest.question;

import com.joss.pp.springboot.app.survey_platform.controllers.constants.ApiConstants;
import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionOptionEntity;
import com.joss.pp.springboot.app.survey_platform.services.question.QuestionOptionService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping(ApiConstants.API_QUESTION_OPTION)
public class QuestionOptionController {

    private final QuestionOptionService questionOptionService;

    public QuestionOptionController(QuestionOptionService questionOptionService) {
        this.questionOptionService = questionOptionService;
    }

    @GetMapping("/question/{id}")
    public ResponseEntity<?> getQuestionOptionsByQuestionId(@PathVariable Long id) {
        List<QuestionOptionEntity> questionOptions = questionOptionService.findByQuestionId(id);
        return ResponseEntity.ok(questionOptions);
    }


}
