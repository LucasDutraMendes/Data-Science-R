# Invert the standard Box-Cox transformation used by car::bcPower.
# This returns a back-transformed point prediction, not a bias-adjusted mean.
inverse_boxcox <- function(value, lambda) {
  stopifnot(is.numeric(value), all(is.finite(value)),
            is.numeric(lambda), length(lambda) == 1L, is.finite(lambda))
  if (abs(lambda) < 1e-8) return(exp(value))
  if (any(1 + lambda * value <= 0)) {
    stop("Prediction is outside the inverse Box-Cox domain.")
  }
  exp(log1p(lambda * value) / lambda)
}
