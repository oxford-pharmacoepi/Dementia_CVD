#Cohort Counts+ Attrition
info(logger, "Summarise cohort count dementia") 
results[["cohort_count_dementia"]] <- cdm$dementia_cohorts_overall|>
  summariseCohortCount()

info(logger, "Summarise cohort count cvd") 
results[["cohort_count_cvd_inc"]] <- cdm$cvd_cohorts_inc |>
  summariseCohortCount()
results[["cohort_count_cvd_prev"]] <- cdm$cvd_cohorts_prev |>
  summariseCohortCount()
results[["cohort_count_stroke_broad_prev"]] <- cdm$stroke_broad_prev |>
  summariseCohortCount()
results[["cohort_count_stroke_narrow_prev"]] <- cdm$stroke_narrow_prev |>
  summariseCohortCount()
results[["cohort_count_stroke_broad_inc"]] <- cdm$stroke_broad_inc |>
  summariseCohortCount()
results[["cohort_count_stroke_narrow_inc"]] <- cdm$stroke_narrow_inc |>
  summariseCohortCount()


info(logger, "Summarise cohort count cvd dementia") 
results[["cohort_count_cvd_dem"]] <- cdm$cvd_dem_cohorts |>
  summariseCohortCount()

info(logger, "Summarise cohort count stroke broad dementia") 
results[["cohort_count_stroke_broad_dem"]] <- cdm$stroke_broad_dem_cohorts|>
  summariseCohortCount()
info(logger, "Summarise cohort count stroke narrow dementia") 
results[["cohort_count_stroke_narrow_dem"]] <- cdm$stroke_narrow_dem_cohorts |>
  summariseCohortCount()


info(logger, "Summarise cohort attrition dementia") 
results[["cohort_attrition_dementia"]] <- cdm$dementia_cohorts_overall |>
  summariseCohortAttrition()

info(logger, "Summarise cohort attrition cvd") 
results[["cohort_attrition_cvd_inc"]] <- cdm$cvd_cohorts_inc |>
  summariseCohortAttrition()
info(logger, "Summarise cohort attrition cvd") 
results[["cohort_attrition_cvd_prev"]] <- cdm$cvd_cohorts_prev |>
  summariseCohortAttrition()

info(logger, "Summarise cohort attrition cvd dementia") 
results[["cohort_attrition_cvd_dem"]] <- cdm$cvd_dem_cohorts |>
  summariseCohortAttrition()

info(logger, "Summarise cohort attrition stroke broad dementia") 
results[["cohort_attrition_stroke_broad_dem"]] <- cdm$stroke_broad_dem_cohorts |>
  summariseCohortAttrition()

info(logger, "Summarise cohort attrition stroke narrow dementia") 
results[["cohort_attrition_stroke_narrow_dem"]] <- cdm$stroke_narrow_dem_cohorts |>
  summariseCohortAttrition()


info(logger, "Summarise cohort code use dementia") 
cdm |> summariseCohortCodeUse(cohortTable = "dementia_cohorts_overall")

info(logger, "Summarise cohort code use cvd") 
cdm |> summariseCohortCodeUse(cohortTable = "cvd_cohorts_prev")
info(logger, "Summarise cohort code use cvd") 
cdm |> summariseCohortCodeUse(cohortTable = "cvd_cohorts_inc")

info(logger, "Summarise cohort code use cvd dementia") 
cdm |> summariseCohortCodeUse(cohortTable = "cvd_dem_cohorts")


info(logger, "Summarise cohort characteristics dementia_cvd") 
results[["summarise_characteristics"]] <- cdm[["cvd_dem_cohorts"]] |>
  addAge(ageGroup = list(c(18,64), c(65, 150))) |>
  addSex() |>
  summariseCharacteristics(
    strata = list("age_group", "sex"),
    "cohortIntersectFlag" = list(
      "Comorbidities prior to index date" = list(
        "targetCohortTable" = "covariates",
        "window" = c(-Inf, 0)
      )
    )
  )

info(logger, "Summarise cohort characteristics stroke_broad_dementa") 
results[["summarise_characteristics"]] <- cdm[["stroke_broad_dem_cohorts"]] |>
  addAge(ageGroup = list(c(18,64), c(65, 150))) |>
  addSex() |>
  summariseCharacteristics(
    strata = list("age_group", "sex"),
    "cohortIntersectFlag" = list(
      "Comorbidities prior to index date" = list(
        "targetCohortTable" = "covariates",
        "window" = c(-Inf, 0)
      )
    )
  )

info(logger, "Summarise cohort characteristics dementia_stroke_narrow") 
results[["summarise_characteristics"]] <- cdm[["stroke_narrow_dem_cohorts"]] |>
  addAge(ageGroup = list(c(18,64), c(65, 150))) |>
  addSex() |>
  summariseCharacteristics(
    strata = list("age_group", "sex"),
    "cohortIntersectFlag" = list(
      "Comorbidities prior to index date" = list(
        "targetCohortTable" = "covariates",
        "window" = c(-Inf, 0)
      )
    )
  )

# #Cohort characteristics dementia_any
# cdm$dementia_cohorts|>
#   addSex()%>%
#   addAge(ageGroup=list(c(18-64), c(65-150),c(18, 150)))%>%
#   CohortCharacteristics::summariseCharacteristics(
#   cohort,
#   cohortId = NULL,
#   strata = list("age", "sex"),
#   counts = TRUE,
#   demographics = TRUE,
#   ageGroup = list (c(18-64), c(65-150),c(18, 150))
# )
# 
# #Cohort characteristics cvd_any
# cdm$cvd_cohorts|>
#   addSex()%>%
#   addAge(ageGroup=list(c(18-64), c(65-150),c(18, 150)))%>%
#   summariseCharacteristics(
#     cohort,
#     cohortId = NULL,
#     strata = list("age", "sex"),
#     counts = TRUE,
#     demographics = TRUE,
#     ageGroup = list (c(18-64), c(65-150),c(18, 150))
#                     )
    

