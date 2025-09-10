package com.joss.pp.springboot.app.survey_platform.repositories.question.jpa;

import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionEntity;
import com.joss.pp.springboot.app.survey_platform.repositories.base.BaseRepository;

import java.util.List;

@Repository
public interface QuestionRepository extends BaseRepository<QuestionEntity, Long> {

    @Query("SELECT q FROM QuestionEntity q WHERE q.questionBank.id = ?1")
    public List<QuestionEntity> findByQuestionBankId(Long questionBankId);

}
