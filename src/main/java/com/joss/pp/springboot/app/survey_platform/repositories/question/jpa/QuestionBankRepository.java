package com.joss.pp.springboot.app.survey_platform.repositories.question.jpa;

import org.springframework.stereotype.Repository;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionBankEntity;
import com.joss.pp.springboot.app.survey_platform.repositories.base.BaseRepository;

@Repository
public interface QuestionBankRepository extends BaseRepository<QuestionBankEntity, Long> {

}
