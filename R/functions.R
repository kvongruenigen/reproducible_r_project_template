create_summary_table <- function(data, group_var, vars) {
  require(dplyr)
  require(tidyr)
  
  # Input validation
  if (!group_var %in% names(data)) {
    stop("group_var not found in data")
  }
  
  if (!all(vars %in% names(data))) {
    stop("Some variables in 'vars' not found in data")
  }
  
  # Convert to symbol
  group_var <- rlang::sym(group_var)
  
  data %>%
    dplyr::group_by(!!group_var) %>%
    dplyr::summarise(
      dplyr::across(
        all_of(vars),
        list(
          mean = ~ mean(.x, na.rm = TRUE),
          sd   = ~ sd(.x, na.rm = TRUE),
          n    = ~ sum(!is.na(.x))
        ),
        .names = "{.col}_{.fn}"
      ),
      .groups = "drop"
    ) %>%
    tidyr::pivot_longer(
      -!!group_var,
      names_to = c("variable", ".value"),
      names_sep = "_"
    ) %>%
    dplyr::mutate(
      summary = ifelse(
        n > 1,
        sprintf("%.1f ± %.1f (n=%d)", mean, sd, n),
        sprintf("%.1f (n=%d)", mean, n)
      )
    ) %>%
    dplyr::select(!!group_var, variable, summary) %>%
    tidyr::pivot_wider(
      names_from = variable,
      values_from = summary
    ) %>%
    dplyr::arrange(!!group_var)
}