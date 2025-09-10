package com.joss.pp.springboot.app.survey_platform.repositories.question.jpa;

import org.springframework.stereotype.Repository;

import com.joss.pp.springboot.app.survey_platform.entities.mysql.question.QuestionTypeEntity;
import com.joss.pp.springboot.app.survey_platform.repositories.base.BaseRepository;

@Repository
public interface QuestionTypeRepository extends BaseRepository<QuestionTypeEntity, Integer> {

}
