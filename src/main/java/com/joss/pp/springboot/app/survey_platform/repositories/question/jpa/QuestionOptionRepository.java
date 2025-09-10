package com.joss.pp.springboot.app.survey_platform.repositories.question.jpa;

import java.util.List;

import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionOptionEntity;
import com.joss.pp.springboot.app.survey_platform.repositories.base.BaseRepository;

@Repository
public interface QuestionOptionRepository extends BaseRepository<QuestionOptionEntity, Long> {

    @Query("SELECT q FROM QuestionOptionEntity q WHERE q.question.id = ?1")
    public List<QuestionOptionEntity> findByQuestionId(Long questionId);

}
