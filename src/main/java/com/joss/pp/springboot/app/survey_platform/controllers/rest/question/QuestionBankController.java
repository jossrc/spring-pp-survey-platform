package com.joss.pp.springboot.app.survey_platform.controllers.rest.question;

import com.joss.pp.springboot.app.survey_platform.controllers.constants.ApiConstants;
import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionBankEntity;
import com.joss.pp.springboot.app.survey_platform.services.question.QuestionBankService;

import java.util.List;

import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping(ApiConstants.API_QUESTION_BANK)
public class QuestionBankController {

    private final QuestionBankService questionBankService;

    public QuestionBankController(QuestionBankService questionBankService) {
        this.questionBankService = questionBankService;
    }

    @GetMapping
    public ResponseEntity<?> getQuestionBanks() {
        List<QuestionBankEntity> questionBanks = questionBankService.findAll();
        return ResponseEntity.ok(questionBanks);
    }

}
