# run the next line if you already have rstan installed
# remove.packages(c("StanHeaders", "rstan"))

install.packages("rstan", repos = c('https://stan-dev.r-universe.dev', getOption("repos")))


example(stan_model, package = "rstan", run.dontrun = TRUE)


library("rstan") # observe startup messages
options(mc.cores = parallel::detectCores())
rstan_options(auto_write = TRUE)


# schools model

schools_dat <- list(
  J = 8,
  y = c(28,  8, -3,  7, -1,  1, 18, 12),
  sigma = c(15, 10, 16, 11,  9, 11, 10, 18)
)


fit <- stan(
  file = 'schools.stan',
  data = schools_dat
)

print(fit)
plot(fit)
pairs(fit, pars = c("mu", "tau", "lp__"))

la <- extract(fit, permuted = TRUE) # return a list of arrays
mu <- la$mu

### return an array of three dimensions: iterations, chains, parameters
a <- extract(fit, permuted = FALSE)

### use S3 functions on stanfit objects
a2 <- as.array(fit)
m <- as.matrix(fit)
d <- as.data.frame(fit)

# rats model

y <- read.table(
  "rats.txt",
  header = TRUE
) |>
  as.matrix()

x <- c(8, 15, 22, 29, 36)

xbar <- mean(x)

N <- nrow(y)

T <- ncol(y)

rats_fit <- stan(
  file= "rats.stan",
  data = list(
    N = N,
    T = T,
    y = y,
    x = x,
    xbar = xbar
  )
)

print(rats_fit)
plot(rats_fit)

library(bayesplot)
mcmc_trace(rats_fit, pars = "mu_alpha")
