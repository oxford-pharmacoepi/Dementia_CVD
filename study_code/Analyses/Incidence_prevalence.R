info(logger, "STARTING INCIDENCE PREVALENCE")
##Overall population cohort 
#generate denominator
info(logger, "Creating denominator")
cdm <- generateDenominatorCohortSet(
  cdm = cdm,
  name = "overall_population",
  cohortDateRange = as.Date(c("2005-01-01", "2024-12-31")),
  ageGroup = list(
    c(18, 150),
    c(65, 150),
    c(18, 64)
  ),
  sex = c("Male", "Female", "Both"),
  daysPriorObservation = 180
)

info(logger, "estimate incidence dementia in overall population")
results[["incidence_dementia"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "dementia_cohorts_overall",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)
#plotIncidence(inc, facet = c("denominator_age_group", "denominator_sex"))

info(logger, "estimate period prevalence dementia in overall population")
results[["period_prevalence_dementia"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "dementia_cohorts_overall",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)
#plotPrevalence(prev_period, facet = c("denominator_age_group", "denominator_sex"))

info(logger, "estimate incidence cvd in overall population")
results[["incidence_cvd"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "cvd_cohorts_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)

#plotIncidence(inc, facet = c("denominator_age_group", "denominator_sex"))

#estimate period prevalence of cvd in overall population
info(logger, "estimate period prevalence cvd in overall population")
results[["period_prevalence_cvd"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "cvd_cohorts_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)
#plotPrevalence(prev_period, facet = c("denominator_age_group", "denominator_sex"))

info(logger, "estimate incidence stroke_broad in overall population")
results[["incidence_stroke_broad"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "stroke_broad_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)


#estimate period prevalence of stroke_broad in overall population
info(logger, "estimate period prevalence stroke_broad in overall population")
results[["period_prevalence_stroke_broad"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "stroke_broad_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)

info(logger, "estimate incidence stroke_narrow in overall population")
results[["incidence_stroke_narrow"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "stroke_narrow_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)


#estimate period prevalence of stroke_narrow in overall population
info(logger, "estimate period prevalence stroke_narrow in overall population")
results[["period_prevalence_stroke_narrow"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "stroke_narrow_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)

info(logger, "estimate incidence hemorr_stroke in overall population")
results[["incidence_hemorr_stroke"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "hemorr_stroke_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)


#estimate period prevalence of hemorr_stroke in overall population
info(logger, "estimate period prevalence hemorr_stroke in overall population")
results[["period_prevalence_hemorr_stroke"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "hemorr_stroke_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)

info(logger, "estimate incidence hemorr_intraparench in overall population")
results[["incidence_hemorr_intraparench"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "hemorr_intraparench_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)


#estimate period prevalence of hemorr_intraparench in overall population
info(logger, "estimate period prevalence hemorr_intraparench in overall population")
results[["period_prevalence_hemorr_intraparench"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "hemorr_intraparench_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)

info(logger, "estimate incidence aria-h in overall population")
results[["incidence_aria_h"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "aria_h_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)


#estimate period prevalence of aria_h in overall population
info(logger, "estimate period prevalence aria_h in overall population")
results[["period_prevalence_aria_h"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "overall_population",
  outcomeTable = "aria_h_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)

##Dementia_CVD cohort 

#generate denominator
info(logger, "generate denominator dementia")
cdm <- generateTargetDenominatorCohortSet(
  cdm = cdm,
  name = "denominator_dementia",
  targetCohortTable = "dementia_cohorts_overall",
  targetCohortId=c("dementia_any_cohort", "ad_broad", "ftd", "lbd", "pdd", "vad", "other", "prionic"),
  cohortDateRange = as.Date(c("2005-01-01", "2024-12-31")),
  ageGroup = list(
    c(18, 150),
    c(65, 150),
    c(18, 64)
  ),
  sex = c("Male", "Female", "Both"),
  daysPriorObservation = 180
)

#estimate incidence CVD in dementia population
info(logger, "estimate incidence cvd among dementia pop")
results[["incidence_cvd_among_dementia_pop"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "cvd_cohorts_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)
#plotIncidence(inc, facet = c("denominator_age_group", "denominator_sex"))

#estimate period prevalence of CVD in dementia population
info(logger, "estimate period prevalence of cvd in dementia pop")
results[["period_prevalence_cvd_among_dementia_pop"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "cvd_cohorts_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)

#estimate incidence stroke_broad in dementia population
info(logger, "estimate incidence stroke_broad among dementia pop")
results[["incidence_stroke_broad_among_dementia_pop"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "stroke_broad_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)
#plotIncidence(inc, facet = c("denominator_age_group", "denominator_sex"))

#estimate period prevalence of stroke_broad in dementia population
info(logger, "estimate period prevalence of stroke_broad in dementia pop")
results[["period_prevalence_stroke_broad_among_dementia_pop"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "stroke_broad_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)

#estimate incidence stroke_narrow in dementia population
info(logger, "estimate incidence stroke_narrow among dementia pop")
results[["incidence_stroke_narrow_among_dementia_pop"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "stroke_narrow_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)
#plotIncidence(inc, facet = c("denominator_age_group", "denominator_sex"))

#estimate period prevalence of stroke_narrow in dementia population
info(logger, "estimate period prevalence of stroke_narrow in dementia pop")
results[["period_prevalence_stroke_narrow_among_dementia_pop"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "stroke_narrow_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)

#estimate incidence hermorr_stroke in dementia population
info(logger, "estimate incidence hemorr_stroke among dementia pop")
results[["incidence_hemorr_stroke_among_dementia_pop"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "hemorr_stroke_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)
#plotIncidence(inc, facet = c("denominator_age_group", "denominator_sex"))

#estimate period prevalence of hemorr_stroke in dementia population
info(logger, "estimate period prevalence of hemorr_stroke in dementia pop")
results[["period_prevalence_hemorr_stroke_among_dementia_pop"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "hemorr_stroke_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)
#estimate incidence hemorr_intraparench in dementia population
info(logger, "estimate incidence hemorr_intraparench among dementia pop")
results[["incidence_hemorr_intraparench_among_dementia_pop"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "hemorr_intraparench_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)
#plotIncidence(inc, facet = c("denominator_age_group", "denominator_sex"))

#estimate period prevalence of hemorr_intraparench in dementia population
info(logger, "estimate period prevalence of hemorr_intraparench in dementia pop")
results[["period_prevalence_hemorr_intraparench_among_dementia_pop"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "hemorr_intraparench_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)

#estimate incidence aria_h in dementia population
info(logger, "estimate incidence aria_h among dementia pop")
results[["incidence_aria_h_among_dementia_pop"]] <- estimateIncidence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "aria_h_inc",
  interval = c("overall","years"),
  repeatedEvents = FALSE,
  outcomeWashout = Inf,
  completeDatabaseIntervals = TRUE
)
#plotIncidence(inc, facet = c("denominator_age_group", "denominator_sex"))

#estimate period prevalence of aria_h in dementia population
info(logger, "estimate period prevalence of aria_h in dementia pop")
results[["period_prevalence_aria_h_among_dementia_pop"]] <- estimatePeriodPrevalence(
  cdm = cdm,
  denominatorTable = "denominator_dementia",
  outcomeTable = "aria_h_prev",
  interval = c("overall","years"),
  completeDatabaseIntervals = TRUE,
  fullContribution = FALSE
)

#plotPrevalence(prev_period, facet = c("denominator_age_group", "denominator_sex"))
info(logger, "FINISHING INCIDENCE PREVALENCE")

#estimate 1 and 5 year cumulative incidence of cvd among populations with dementia
info(logger, "estimate 1 and 5 year cumulative incidence of cvd among populations with dementia - 0 washout")
results[["competing_risk_cvd_0_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                                     targetCohortTable = "dementia_cohorts_criteria",
                                                                                     outcomeCohortTable = "cvd_cohorts_inc",
                                                                                     outcomeWashout = 0,
                                                                                     competingOutcomeCohortTable = "death_dementia",
                                                                            censorOnDate = as.Date("2024-12-31"),
                                                                            followUpDays = 5 * 365)

info(logger, "estimate 1 and 5 year cumulative incidence of cvd among populations with dementia - Inf washout")
results[["competing_risk_cvd_inf_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                                       targetCohortTable = "dementia_cohorts_criteria",
                                                                                       outcomeCohortTable = "cvd_cohorts_inc",
                                                                                       outcomeWashout = Inf,
                                                                                       competingOutcomeCohortTable = "death_dementia",
                                                                              censorOnDate = as.Date("2024-12-31"),
                                                                              followUpDays = 5 * 365)


#estimate 1 and 5 year cumulative incidence of stroke_broad among populations with dementia
info(logger, "estimate 1 and 5 year cumulative incidence of stroke_broad among populations with dementia - 0 washout")
results[["competing_risk_stroke_broad_0_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                               targetCohortTable = "dementia_cohorts_criteria",
                                                                               outcomeCohortTable = "stroke_broad_inc",
                                                                               outcomeWashout = 0,
                                                                               competingOutcomeCohortTable = "death_dementia",
                                                                               censorOnDate = as.Date("2024-12-31"),
                                                                               followUpDays = 5 * 365)

info(logger, "estimate 1 and 5 year cumulative incidence of stroke_broad among populations with dementia - Inf washout")
results[["competing_risk_stroke_broad_inf_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                               targetCohortTable = "dementia_cohorts_criteria",
                                                                               outcomeCohortTable = "stroke_broad_inc",
                                                                               outcomeWashout = Inf,
                                                                               competingOutcomeCohortTable = "death_dementia",
                                                                               censorOnDate = as.Date("2024-12-31"),
                                                                               followUpDays = 5 * 365)
#estimate 1 and 5 year cumulative incidence of stroke_narrow among populations with dementia
info(logger, "estimate 1 and 5 year cumulative incidence of stroke_narrow among populations with dementia - 0 washout")
results[["competing_risk_stroke_narrow_0_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                                     targetCohortTable = "dementia_cohorts_criteria",
                                                                                     outcomeCohortTable = "stroke_narrow_inc",
                                                                                     outcomeWashout = 0,
                                                                                     competingOutcomeCohortTable = "death_dementia",
                                                                                     censorOnDate = as.Date("2024-12-31"),
                                                                                     followUpDays = 5 * 365)

info(logger, "estimate 1 and 5 year cumulative incidence of stroke_narrow among populations with dementia - Inf washout")
results[["competing_risk_stroke_narrow_inf_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                                       targetCohortTable = "dementia_cohorts_criteria",
                                                                                       outcomeCohortTable = "stroke_narrow_inc",
                                                                                       outcomeWashout = Inf,
                                                                                       competingOutcomeCohortTable = "death_dementia",
                                                                                       censorOnDate = as.Date("2024-12-31"),
                                                                                       followUpDays = 5 * 365)

#estimate 1 and 5 year cumulative incidence of hemorr stroke among populations with dementia
info(logger, "estimate 1 and 5 year cumulative incidence of hemorr stroke among populations with dementia - 0 washout")
results[["competing_risk_hemorrstroke_0_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                               targetCohortTable = "dementia_cohorts_criteria",
                                                                               outcomeCohortTable = "hemorr_stroke_inc",
                                                                               outcomeWashout = 0,
                                                                               competingOutcomeCohortTable = "death_dementia",
                                                                               censorOnDate = as.Date("2024-12-31"),
                                                                               followUpDays = 5 * 365)

info(logger, "estimate 1 and 5 year cumulative incidence of hemorr stroke among populations with dementia - Inf washout")
results[["competing_risk_hemorrstroke_inf_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                                 targetCohortTable = "dementia_cohorts_criteria",
                                                                                 outcomeCohortTable = "hemorr_stroke_inc",
                                                                                 outcomeWashout = Inf,
                                                                                 competingOutcomeCohortTable = "death_dementia",
                                                                                 censorOnDate = as.Date("2024-12-31"),
                                                                                 followUpDays = 5 * 365)

#estimate 1 and 5 year cumulative incidence of ICH among populations with dementia
info(logger, "estimate 1 and 5 year cumulative incidence of parenq hemorr among populations with dementia - 0 washout")
results[["competing_risk_ich_0_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                                     targetCohortTable = "dementia_cohorts_criteria",
                                                                                     outcomeCohortTable = "hemorr_intraparench_inc",
                                                                                     outcomeWashout = 0,
                                                                                     competingOutcomeCohortTable = "death_dementia",
                                                                            censorOnDate = as.Date("2024-12-31"),
                                                                            followUpDays = 5 * 365)

info(logger, "estimate 1 and 5 year cumulative incidence of hemorr parenq among populations with dementia - Inf washout")
results[["competing_risk_ich_inf_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                                       targetCohortTable = "dementia_cohorts_criteria",
                                                                                       outcomeCohortTable = "hemorr_intraparench_inc",
                                                                                       outcomeWashout = Inf,
                                                                                       competingOutcomeCohortTable = "death_dementia",
                                                                              censorOnDate = as.Date("2024-12-31"),
                                                                              followUpDays = 5 * 365)

#estimate 1 and 5 year cumulative incidence of ARIA-H among populations with dementia
info(logger, "estimate 1 and 5 year cumulative incidence of ariah among populations with dementia - 0 washout")
results[["competing_risk_ariah_0_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                            targetCohortTable = "dementia_cohorts_criteria",
                                                                            outcomeCohortTable = "aria_h_inc",
                                                                            outcomeWashout = 0,
                                                                            competingOutcomeCohortTable = "death_dementia",
                                                                            censorOnDate = as.Date("2024-12-31"),
                                                                            followUpDays = 5 * 365)

info(logger, "estimate 1 and 5 year cumulative incidence of ARIA-H among populations with dementia - Inf washout")
results[["competing_risk_ariah_inf_washout"]]  <- estimateCompetingRiskSurvival(cdm,
                                                                              targetCohortTable = "dementia_cohorts_criteria",
                                                                              outcomeCohortTable = "aria_h_inc",
                                                                              outcomeWashout = Inf,
                                                                              competingOutcomeCohortTable = "death_dementia",
                                                                              censorOnDate = as.Date("2024-12-31"),
                                                                              followUpDays = 5 * 365)