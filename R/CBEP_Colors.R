#' Qualitative Colors for CBEP Graphics
#'
#' @description
#'  These functions define default discrete color palettes for CBEP 2026
#'  State of the Bay Graphics.
#'
#'  The `cbep_colors()` and `cbep_colors_drk()` functions each define a
#'  five color sequence useful for standardizing look and feel of CBEP
#'  graphics. Colors in the palettes are derived from CBEP's updated
#'  branding guidelines. These are categorical, not continuous color
#'  sequences, so they are not well suited to depicting quantitative
#'  values.
#'
#'  `cbep_colors` returns a vector of five colors related to CBEP
#'  branding that provide good perceptual separation for viewers,
#'  including those with a variety of visual perception challenges.
#'
#'  `cbep_colors_drk` Is similar, but it returns a color vector that
#'  swaps out a dark blue color for a light blue. The resulting palette
#'  works slightly better against a dark background.
#'  
#'  `cbep_background` takes one argument, One of "White", "Shore" or
#'  "Sky" and returns a single R hex color string specifying that color.
#'
#'  The four scale functions (`scale_color_CBEP()`, `scale_fill_CBEP()`,
#'  `scale_color_CBEP_drk()` and `scale_fill_CBEP_drk_()`) are thin
#'  wrappers around the  `ggplot2` color and fill scale functions
#'  `scale_color_manual()` and `scale_fill_manual()`. These functions
#'  pre-select CBEP discrete color values for the color and fill scales.
#'  Usage otherwise matches the source functions.
#' 
#' @examples
#'     cbep_colors()
#'     cbep_colors()[5]
#'     
#'     df <- data.frame(x = 1:25, y =(1:25)^2-3*(1:25)+2,
#'                      col = rep(c("A","B","C","D","E"), each = 5))
#'     ggplot2::ggplot(df, ggplot2::aes(x=x, y=y, color  = col))+
#'     ggplot2::geom_point() +
#'     scale_color_cbep()
#'     
#' @export
cbep_colors <- function() {
  CBEP_COLORS
}

#' @rdname  cbep_colors 
#'  
#' @export
cbep_colors_drk <-  function() {
  CBEP_COLORS_DRK
}

#' @rdname cbep_colors
#' @param selection String. One of "White", "Shore" (an off-white) or "Sky"
#'   (a sky blue).
#' 
#' @export
cbep_background <- function(selection = c("White", "Shore", "Sky")) {
  selected <- match.arg(selection) # Validate and match the arguments
  CBEP_BACKGROUNDS[[selection]]
}

#' @rdname cbep_colors
#' 
#' @export
scale_color_cbep <- function(...) {                         #TODO:  Reimplement with changeable default colors?
  ggplot2::scale_color_manual(values = CBEP_COLORS, ...)
}
#' @rdname cbep_colors
#'
#' @export
scale_fill_cbep <- function(...) {
  ggplot2::scale_fill_manual(values = CBEP_COLORS, ...)
}

#' @rdname cbep_colors
#' 
#' @export
scale_color_cbep_drk <- function(...) {
  ggplot2::scale_color_manual(values = CBEP_COLORS_DRK, ...)
}

#' @rdname cbep_colors
#' 
#' @export
scale_fill_cbep_drk <- function(...) {
  ggplot2::scale_color_manual(values = CBEP_COLORS_DRK, ...)
}