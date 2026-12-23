log4r::info(logger, "Running Phenotype Diagnostics")
#results <- list()

options("PhenotypeR_summariseLargeScaleCharacteristics_episodeInWindow" = c("drug_exposure", "visit_occurrence"))

##diagnostics

# results[["dementia_cohorts_incprev"]] <- phenotypeDiagnostics(
#   cdm[["dementia_cohorts_incprev"]], 
#   databaseDiagnostics=list(),
#   codelistDiagnostics=list(),
#   cohortDiagnostics=list(),
#   populationDiagnostics = list(),
#   stagingDirectory = "~/Dementia_CVD/diagnostics_code/results")
# results[["dementia_cohorts_incprev"]] <- results[["dementia_cohorts_incprev"]] |>
#   filterSettings(result_type != "summarise_log_file")  
# exportSummarisedResult(path = here("results","individual_results"), fileName = "dementia_cohorts_incprev.csv")

# results[["cvd_conditions_inc"]] <- phenotypeDiagnostics(
#   cdm[["cvd_conditions_inc"]], 
#   databaseDiagnostics=NULL,
#   codelistDiagnostics=list(),
#   cohortDiagnostics=list(),
#   populationDiagnostics = list(),
#   stagingDirectory = "~/Dementia_CVD/diagnostics_code/results")
# results[["cvd_conditions_inc"]] <- results[["cvd_conditions_inc"]] |>
#   filterSettings(result_type != "summarise_log_file") 
# exportSummarisedResult(path = here("results","individual_results"), fileName = "cvd_conditions_inc.csv")
# 
# results[["cvd_conditions_prev"]] <- phenotypeDiagnostics(
#   cdm[["cvd_conditions_prev"]], 
#   databaseDiagnostics=NULL,
#   codelistDiagnostics=list(),
#   cohortDiagnostics=list(),
#   populationDiagnostics = list(),
#   stagingDirectory = "~/Dementia_CVD/diagnostics_code/results")
# results[["cvd_conditions_prev"]] <- results[["cvd_conditions_prev"]] |>
#   filterSettings(result_type != "summarise_log_file") 
# exportSummarisedResult(path = here("results","individual_results"), fileName = "cvd_conditions_prev.csv")
# 
# results[["stroke_broad_conditions_inc"]] <- phenotypeDiagnostics(
#   cdm[["stroke_broad_conditions_inc"]], 
#   databaseDiagnostics=NULL,
#   codelistDiagnostics=list(),
#   cohortDiagnostics=list(),
#   populationDiagnostics = list(),
#   stagingDirectory = "~/Dementia_CVD/diagnostics_code/results")
# results[["stroke_broad_conditions_inc"]] <- results[["stroke_broad_conditions_inc"]] |>
#   filterSettings(result_type != "summarise_log_file") 
# exportSummarisedResult(path = here("results","individual_results"), fileName = "stroke_broad_conditions_inc.csv")

results[["stroke_broad_conditions_prev"]] <- phenotypeDiagnostics(
  cdm[["stroke_broad_conditions_prev"]], 
  databaseDiagnostics=NULL,
  codelistDiagnostics=list(),
  cohortDiagnostics=list(),
  populationDiagnostics = list(),
  stagingDirectory = "~/Dementia_CVD/diagnostics_code/results")
results[["stroke_broad_conditions_prev"]] <- results[["stroke_broad_conditions_prev"]] |>
  filterSettings(result_type != "summarise_log_file") 
exportSummarisedResult(path = here("results","individual_results"), fileName = "stroke_broad_conditions_prev.csv")

results[["stroke_narrow_conditions_inc"]] <- phenotypeDiagnostics(
  cdm[["stroke_narrow_conditions_inc"]], 
  databaseDiagnostics=NULL,
  codelistDiagnostics=list(),
  cohortDiagnostics=list(),
  populationDiagnostics = list(),
  stagingDirectory = "~/Dementia_CVD/diagnostics_code/results")
results[["stroke_narrow_conditions_inc"]] <- results[["stroke_narrow_conditions_inc"]] |>
  filterSettings(result_type != "summarise_log_file") 
exportSummarisedResult(path = here("results","individual_results"), fileName = "stroke_narrow_conditions_inc.csv")

results[["stroke_narrow_conditions_prev"]] <- phenotypeDiagnostics(
  cdm[["stroke_narrow_conditions_prev"]], 
  databaseDiagnostics=NULL,
  codelistDiagnostics=list(),
  cohortDiagnostics=list(),
  populationDiagnostics = list(),
  stagingDirectory = "~/Dementia_CVD/diagnostics_code/results")
results[["stroke_narrow_conditions_prev"]] <- results[["stroke_narrow_conditions_prev"]] |>
  filterSettings(result_type != "summarise_log_file") 
exportSummarisedResult(path = here("results","individual_results"), fileName = "stroke_narrow_conditions_prev.csv")

# results[["hemorr_conditions"]] <- phenotypeDiagnostics(
#   cdm[["hemorr_conditions"]], 
#   databaseDiagnostics=NULL,
#   codelistDiagnostics=list(),
#   cohortDiagnostics=list(),
#   populationDiagnostics = list(),
#   stagingDirectory = "~/Dementia_CVD/diagnostics_code/results")
# results[["hemorr_conditions"]] <- results[["hemorr_conditions"]] |>
#   filterSettings(result_type != "summarise_log_file") 
# exportSummarisedResult(path = here("results","individual_results"), fileName = "hemorr_conditions.csv")

# #per evitar error duplicate results
# results <- results |>
#   purrr::map(\(x) {
#     x |>omopgenerics::filterSettings(result_type != "summarise_log_file")
#   }) |> omopgenerics::bind()

results1 <- bind(results) #Marta's code without specifying the name of the database

exportSummarisedResult(
  results1,
  fileName = "results_{cdm_name}_{date}.csv",
  path = here::here("results"),
  minCellCount = minCellCount
)


# result1 <-omopgenerics::importSummarisedResult(here::here("results"))
# 
# shinyDiagnostics(result1, here::here())

