## ----include = FALSE----------------------------------------------------------
knitr::opts_chunk$set(
  collapse = TRUE,
  comment = "#>",
  fig.width = 6,
  fig.height = 4,
  dpi = 96
)
# Keep the vignette within CRAN's limit of two cores.
options(ggumap.n_threads = 1)

## ----setup--------------------------------------------------------------------
library(ggplot2)
library(ggumap)

## ----first--------------------------------------------------------------------
penguins <- palmerpenguins::penguins

ggplot(penguins, aes(colour = species)) +
  geom_umap(na.rm = TRUE)

## ----scaled-------------------------------------------------------------------
ggplot(penguins, aes(colour = species)) +
  geom_umap(scale = TRUE, na.rm = TRUE) +
  theme_umap()

## ----features-----------------------------------------------------------------
ggplot(na.omit(penguins), aes(colour = species, shape = sex)) +
  geom_umap(features = bill_length_mm:body_mass_g, scale = TRUE) +
  theme_umap()

## ----layers, fig.height = 5---------------------------------------------------
cars <- transform(mtcars, model = rownames(mtcars))

ggplot(cars, aes(label = model, colour = factor(cyl))) +
  geom_umap(scale = TRUE, n_neighbors = 5, min_dist = 1) +
  stat_umap(
    geom = "text", scale = TRUE, n_neighbors = 5, min_dist = 1,
    size = 2.5, hjust = -0.12, show.legend = FALSE,
    check_overlap = TRUE
  ) +
  scale_x_continuous(expand = expansion(mult = c(0.05, 0.25))) +
  labs(colour = "cylinders") +
  theme_umap()

## ----density, eval = requireNamespace("MASS", quietly = TRUE)-----------------
emb <- umap_embed(na.omit(penguins), bill_length_mm:body_mass_g, scale = TRUE, seed = 1)
ggplot(emb, aes(UMAP1, UMAP2)) +
  geom_density_2d_filled(contour_var = "ndensity") +
  theme_umap()

## ----knn-dist-----------------------------------------------------------------
ggplot(penguins) +
  geom_umap(
    aes(colour = after_stat(knn_dist)),
    features = bill_length_mm:body_mass_g, scale = TRUE, na.rm = TRUE
  ) +
  scale_colour_viridis_c() +
  theme_umap()

## ----facets, fig.height = 3---------------------------------------------------
ggplot(penguins, aes(colour = sex)) +
  geom_umap(features = bill_length_mm:body_mass_g, scale = TRUE, na.rm = TRUE) +
  facet_wrap(vars(species)) +
  theme_umap()

## ----tuning-------------------------------------------------------------------
ggplot(penguins, aes(colour = species)) +
  geom_umap(
    features = bill_length_mm:body_mass_g, scale = TRUE, na.rm = TRUE,
    n_neighbors = 50, min_dist = 0.8
  ) +
  theme_umap()

## ----seed, fig.height = 3-----------------------------------------------------
ggplot(penguins, aes(colour = species)) +
  geom_umap(
    features = bill_length_mm:body_mass_g, scale = TRUE, na.rm = TRUE,
    seed = 2
  ) +
  theme_umap()

## ----embed--------------------------------------------------------------------
emb <- umap_embed(penguins, bill_length_mm:body_mass_g, scale = TRUE, seed = 1)
head(emb)

