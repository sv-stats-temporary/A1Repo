# LIBS
pacman::p_load(conflicted, tidyverse, targets, table1, inspectdf, skimr)

 
# READ IN DATA
pixar_films <- readr::read_csv(
  'https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-03-11/pixar_films.csv'
)
public_response <- readr::read_csv(
  'https://raw.githubusercontent.com/rfordatascience/tidytuesday/main/data/2025/2025-03-11/public_response.csv'
)

# COMBINE
pixar <- pixar_films |> left_join(public_response, by = "film")
setdiff(pixar$film, public_response$film)

# CLEANING
pixar <- pixar |>
  dplyr::filter(!is.na(film)) |>
  filter(!is.na(rotten_tomatoes))

# PROCESSING
pixar <- pixar |>
  mutate(
    across(
      c(cinema_score, film_rating),
      factor
    )
  ) |>
  mutate(
    release_date = ymd(release_date),
    year = year(release_date)
  ) |>
  relocate(year, .after = release_date)
pixar |> print()

# EDA
table1(
  ~ rotten_tomatoes + metacritic + cinema_score + critics_choice | film_rating,
  pixar
)

p1 =inspect_cat(pixar) |> show_plot()
p2 =inspect_num(pixar) |> show_plot()
p_load(patchwork)
p1/p2

skim(pixar)

pixar |>
  select(where(is.numeric)) |>
  cor(use = "pairwise.complete.obs") |>
  corrplot::corrplot(
    method = "square",
    tl.col = "black"
  )

get_categorical_correlation <- function(df) {
  n <- ncol(df)
  M <- matrix(0, ncol = n, nrow = n)
  for (i in 1:n) {
    for (j in 1:n) {
      M[i, j] <- tryCatch(
        rstatix::cramer_v(df[[i]], df[[j]]),
        error = function(e) {
          var1 <- colnames(df[i])
          var2 <- colnames(df[j])
          cat(str_glue("Problems with {var1} and {var2}"))
          return(NA)
        }
      )
    }
  }
  # Add names
  labels <- colnames(df)
  labels <- str_sub(labels, 1, 20)
  rownames(M) <- labels
  colnames(M) <- labels
  return(M)
}
pixar |>
  select(where(is.factor)) |>
  get_categorical_correlation() |>
  corrplot::corrplot(
    na.label = "x",
    tl.col = "black",
    col.lim = c(0, 1),
    method = "square"
  )

inspect_na(pixar) |> show_plot()


# BIVAR
pixar |>
  ggplot(
    aes(year, rotten_tomatoes, fill = film_rating)
  ) +
  geom_point(pch = 21, size = 3) +
  scale_fill_viridis_d()

# MODEL
model <- lm(rotten_tomatoes ~ year * film_rating, data = pixar)
summary(model)

# ASSUMPTIONS
gglm::gglm(model)

# POISSON ATTEMPT
pixar$rr = 100 - pixar$rotten_tomatoes
m2 = glm(rr ~ year * film_rating, data = pixar,family = poisson)
summary(m2)
gglm::gglm(m2)
