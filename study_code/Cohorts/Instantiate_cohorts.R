
log4r::info(logger, "Creating cohorts") 
log4r::info(logger, "Creating dementia condition based cohorts") 

##dementia cohorts
#dementia conditions codes
dementia_codes<- omopgenerics::importCodelist(here::here("Cohorts","Code_lists_dem"), 
                                              type = "csv")

cdm$dementia_conditions <- CohortConstructor::conceptCohort(cdm, 
                                                            conceptSet = dementia_codes,
                                                            exit = "event_end_date",
                                                            overlap="merge", 
                                                            name = "dementia_conditions",
                                                            useRecordsBeforeObservation = FALSE) |> 
  exitAtObservationEnd()

#omopgenerics::cohortCount(cdm$dementia_conditions) 
#settings(cdm$dementia_conditions)

#dementia_drugs
log4r::info(logger, "creating drug codelists") 
dementia_drug_codes <- omopgenerics::importCodelist(path = here::here("Cohorts", "Code_lists_drugs"), type = "csv")

log4r::info(logger, "creating dementia drug based cohorts") 
cdm$dementia_drugs <- conceptCohort(cdm,
                                    conceptSet = dementia_drug_codes,
                                    table = "drug_exposure",
                                    exit = "event_end_date",
                                    name = "dementia_drugs")|>  exitAtObservationEnd()

#bind dementia drugs and dementia conditions
log4r::info(logger, "Binding dementia drugs and dementia conditions into the same table") 
cdm <- bind(cdm[["dementia_drugs"]],
            cdm[["dementia_conditions"]],
            name="dementia_cohorts")

log4r::info(logger, "Union dementia drugs and dementia conditions") 
cdm$dementia_cohorts_incprev <- unionCohorts(cdm$dementia_cohorts,
                                     cohortName = NULL, 
                                     keepOriginalCohorts = TRUE,
                                     name ="dementia_cohorts_incprev")

log4r::info(logger, "Creating cvd cohorts") 


###CVD cohorts
log4r::info(logger, "Import cvd codelists")
 cvd_codes_inc<- omopgenerics::importCodelist(here::here("Cohorts","Code_lists_cvd_inc"),
                                              type = "csv")
 cvd_codes_prev<- omopgenerics::importCodelist(here::here("Cohorts","Code_lists_cvd_prev"),
                                              type = "csv")

 log4r::info(logger, "Instantiate cvd cohorts incident and prevalent")
 cdm$cvd_conditions_inc <- CohortConstructor::conceptCohort(cdm,
                                                            conceptSet = cvd_codes_inc,
                                                            exit = "event_end_date",
                                                            overlap="merge",
                                                            name = "cvd_conditions_inc",
                                                            useRecordsBeforeObservation = FALSE)|>
   exitAtObservationEnd()

 cdm$cvd_conditions_prev <- CohortConstructor::conceptCohort(cdm,
                                                             conceptSet = cvd_codes_prev,
                                                             exit = "event_end_date",
                                                             overlap="merge",
                                                             name = "cvd_conditions_prev",
                                                             useRecordsBeforeObservation = FALSE)|>
   exitAtObservationEnd()

 log4r::info(logger, "Union cvd cohorts")
 cdm$cvd_cohorts_inc <- CohortConstructor::unionCohorts(cdm$cvd_conditions_inc,
                                                        cohortName = "cvd_overall_inc",
                                                        keepOriginalCohorts = TRUE,
                                                        name ="cvd_cohorts_inc")

 cdm$cvd_cohorts_prev <- CohortConstructor::unionCohorts(cdm$cvd_conditions_prev,
                                                         cohortName = "cvd_overall_prev",
                                                         keepOriginalCohorts = TRUE,
                                                         name ="cvd_cohorts_prev")
#settings(cdm$cvd_cohorts)

##stroke cohorts
 log4r::info(logger, "Instantiate stroke broad incident cohorts")
 stroke_broad_inc_codes<- omopgenerics::importCodelist(here::here("Cohorts","Code_lists_stroke_broad_inc"),
type = "csv")

 #stroke_broad_inc_codes <- stroke_broad_inc_codes["stroke_broad_inc"]
 cdm$stroke_broad_conditions_inc <- CohortConstructor::conceptCohort(cdm,
                                                                  conceptSet = stroke_broad_inc_codes,
                                                                  exit = "event_end_date",
                                                                  overlap="merge",
                                                                  name = "stroke_broad_conditions_inc",
                                                                  useRecordsBeforeObservation = FALSE)|>
   exitAtObservationEnd()

log4r::info(logger, "Instantiate stroke broad prev cohorts")
stroke_broad_prev_codes<- omopgenerics::importCodelist(here::here("Cohorts","Code_lists_stroke_broad_prev"),
                                                       type = "csv")

#stroke_broad_prev_codes <- stroke_broad_prev_codes["stroke_broad_prev"]
cdm$stroke_broad_conditions_prev <- CohortConstructor::conceptCohort(cdm,
                                                                     conceptSet = stroke_broad_prev_codes,
                                                                     exit = "event_end_date",
                                                                     overlap="merge",
                                                                     name = "stroke_broad_conditions_prev",
                                                                     useRecordsBeforeObservation = FALSE)|>
  exitAtObservationEnd()

log4r::info(logger, "Instantiate stroke narrow incident cohorts")
stroke_narrow_inc_codes<- omopgenerics::importCodelist(here::here("Cohorts","Code_lists_stroke_narrow_inc"),
                                                       type = "csv")

#stroke_narrow_inc_codes <- stroke_narrow_inc_codes["stroke_narrow_inc"]
cdm$stroke_narrow_conditions_inc <- CohortConstructor::conceptCohort(cdm,
                                                                     conceptSet = stroke_narrow_inc_codes,
                                                                     exit = "event_end_date",
                                                                     overlap="merge",
                                                                     name = "stroke_narrow_conditions_inc",
                                                                     useRecordsBeforeObservation = FALSE)|>
  exitAtObservationEnd()

log4r::info(logger, "Instantiate stroke narrow prevalent cohorts")
stroke_narrow_prev_codes<- omopgenerics::importCodelist(here::here("Cohorts","Code_lists_stroke_narrow_prev"),
                                                        type = "csv")

#stroke_narrow_prev_codes <- stroke_narrow_prev_codes["stroke_narrow_inc"]
cdm$stroke_narrow_conditions_prev <- CohortConstructor::conceptCohort(cdm,
                                                                      conceptSet = stroke_narrow_prev_codes,
                                                                      exit = "event_end_date",
                                                                      overlap="merge",
                                                                      name = "stroke_narrow_conditions_prev",
                                                                      useRecordsBeforeObservation = FALSE)|>
  exitAtObservationEnd()

#hemorr cohorts

log4r::info(logger, "Instantiate hemorr_stroke cohort") 
hemorr_stroke_codes<- omopgenerics::importCodelist(here::here("Cohorts","Code_lists_hemorr", "hemorr_stroke.csv"),
                                                         type = "csv")
cdm$hemorr_stroke <- CohortConstructor::conceptCohort(cdm, 
                                                            conceptSet = hemorr_stroke_codes,
                                                            exit = "event_end_date",
                                                            overlap="merge", 
                                                            name = "hemorr_stroke",
                                                            useRecordsBeforeObservation = FALSE)|>
  exitAtObservationEnd()

log4r::info(logger, "Instantiate hemorr_parenq cohort") 
hemorr_intraparench_codes<- omopgenerics::importCodelist(here::here("Cohorts","Code_lists_hemorr", "hemorr_intraparench.csv"),
                                         type = "csv")
cdm$hemorr_intraparench <- CohortConstructor::conceptCohort(cdm, 
                                                       conceptSet = hemorr_intraparench_codes,
                                                       exit = "event_end_date",
                                                       overlap="merge", 
                                                       name = "hemorr_intraparench",
                                                       useRecordsBeforeObservation = FALSE)|>
  exitAtObservationEnd()


log4r::info(logger, "Instantiate ARIA_H cohort") 
aria_h_codes<- omopgenerics::importCodelist(here::here("Cohorts","Code_lists_hemorr", "aria_h"),
                                                   type = "csv")

cdm$aria_h <- CohortConstructor::conceptCohort(cdm, 
                                                         conceptSet = aria_h_codes,
                                                         exit = "event_end_date",
                                                         overlap="merge", 
                                                         name = "aria_h",
                                                         useRecordsBeforeObservation = FALSE)|>
  exitAtObservationEnd()


###CVD_dem cohorts
#bind exposures and outcomes for characterisation
log4r::info(logger, "Intersect dem cohortl") 
cdm$cvd_dem_cohorts_criteria_incprev <- cdm$dementia_cohorts_incprev |>
  requireCohortIntersect(cohortId = "dementia_cohorts_incprev",
                         targetCohortTable="cvd_cohorts_incprev",
                         targetCohortId = "cvd_overall",
                         window=c(-Inf, Inf), 
                         intersections=c(1,Inf),
                         name="cvd_dem_cohorts_criteria_incprev")
cdm$stroke_broad_dem_cohorts_criteria_incprev <- cdm$dementia_cohorts_incprev |>
  requireCohortIntersect (cohortId = "dementia_cohorts_incprev",
                         targetCohortTable="stroketia_conditions_broad",
                         targetCohortId = NULL,
                         window=c(-Inf, Inf), 
                         intersections=c(1,Inf),
                         name="stroke_broad_dem_cohorts_criteria_incprev")

cdm$stroke_narrow_dem_cohorts_criteria_incprev <- cdm$dementia_cohorts_incprev |>
  requireCohortIntersect (cohortId = "dementia_cohorts_incprev",
                         targetCohortTable="stroketia_conditions_narrow",
                         targetCohortId = NULL,
                         window=c(-Inf, Inf), 
                         intersections=c(1,Inf),
                         name="stroke_narrow_dem_cohorts_criteria_incprev")

log4r::info(logger, "Require demographics to dem_cvd cohorts") 
cdm$cvd_dem_cohorts<- cdm$cvd_dem_cohorts_criteria_incprev |> 
  requireDemographics(indexDate = "cohort_start_date",
                      ageRange = list(c(18,150)),
                      sex=c("Both"),
                      minPriorObservation=180,
                      name = "cvd_dem_cohorts")

cdm$stroke_broad_dem_cohorts<- cdm$stroke_broad_dem_cohorts_criteria_incprev |> 
  requireDemographics(indexDate = "cohort_start_date",
                      ageRange = list(c(18,150)),
                      sex=c("Both"),
                      minPriorObservation=180,
                      name = "stroke_broad_dem_cohorts")

cdm$stroke_narrow_dem_cohorts<- cdm$stroke_narrow_dem_cohorts_criteria_incprev |> 
  requireDemographics(indexDate = "cohort_start_date",
                      ageRange = list(c(18,150)),
                      sex=c("Both"),
                      minPriorObservation=180,
                      name = "stroke_narrow_dem_cohorts")

log4r::info(logger, "Require demographics to dementia cohorts") 
cdm$dementia_cohorts <- cdm$dementia_cohorts_incprev |>
  requireDemographics(indexDate = "cohort_start_date",
                      ageRange = list(c(18,150)),
                      sex=c("Both"),
                      minPriorObservation=180,
                      name = "dementia_cohorts")

log4r::info(logger, "Require demographics to cvd cohorts") 
cdm$cvd_cohorts <- cdm$cvd_cohorts_incprev|>
  requireDemographics(indexDate = "cohort_start_date",
                      ageRange = list(c(18,150)),
                      sex=c("Both"),
                      minPriorObservation=180,
                      name = "cvd_cohorts")


#settings(cdm$cvd_dem_cohorts)
#cdm$cvd_dem_cohorts%>%
# count(cohort_definition_id)%>%
#collect()

#names <- cdm$cvd_dem_cohorts |> settings() |> pull("cohort_name")
#new_names <- paste0(names, "_", "intersection")
#cdm$cvd_dem_cohorts <- cdm$cvd_dem_cohorts |>
 # renameCohort(new_names, cohortId = names)


###covariates
log4r::info(logger, "Import codelists covariates") 
covariates <- omopgenerics::importCodelist(here::here("Cohorts","Code_lists_covariates"), 
                                               type = "csv")

log4r::info(logger, "Instantiate covariates cohorts") 
cdm$covariates <- CohortConstructor::conceptCohort(cdm, 
                                           conceptSet = covariates,
                                           exit = "event_end_date",
                                           overlap="merge",
                                           name = "covariates",
                                           useRecordsBeforeObservation = FALSE) |>  
  exitAtObservationEnd()

##death cohorts
log4r::info(logger, "Instantiate death cohort") 
cdm$death_dementia<-deathCohort(cdm,
                            subsetCohort = "dementia_cohorts_incprev",
                            name="death_dementia") 
                        
 