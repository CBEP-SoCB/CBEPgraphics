#' Diverging Color Gradients for CBEP Graphics
#'
#' Functions to support use one of seven preferred diverging color gradients
#' that align with CBEP brand colors. These are  continuous diverging color
#' gradients suitable for quantitative values around a central value (usually
#' 0).
#' 
#' These functions generate selected color gradients with "dark" extremes
#' derived from CBEP's brand colors. The functions are a thin wrappers around
#' `ggplot2`'s `scale_color_gradient2()` and `scale_fill_gradient2()` functions.
#' Function arguments when not mentioned here reflect usage in those functions,
#' except that The names of the gradients reflect the low and high
#' 
#' Available divergent color schemes (<low color>-<high color>) include 
#' "blue_orange", "blue_brown", "blue_flesh", "teal_orange", "blue_teal", 
#' "teal_sky", and "sky_green".  The first four offer cool/warm color 
#' combinations while the last three offer diverging gradients of contrasting
#' cool colors. 
#' 
#' @param nm One of "blue_orange", "blue_brown", "blue_flesh", "teal_orange",
#'   "blue_teal", "teal_sky", or "sky_green". These color pairs specify the
#'   `low` and the `high` colors in the diverging gradient. 
#' @param mid Color to use for the middle of the range. Defaults to R's
#'   `"grey90"` which is a pale neutral grey. Sometimes another mid color is
#'   needed for visual contrast with the background. Typically would be a light
#'   color perceptually unrelated to both the low and high colors.
#' @param ... Additional arguments passed to `scale_color_gradient2()` or 
#'   `scale_fill_gradient2()`.
#' @returns A color or fill scale that can be incorporated into a ggplot graphic
#'   work flow.
#' 
#' 
#' @export
scale_color_cbep_diverging <-  function(nm = c("blue_orange", "blue_brown", 
                                               "blue_flesh",  "teal_orange",
                                               "blue_teal",  "teal_sky",
                                               "sky_green"),
                                        ...,
                                        mid = NULL) {
  
  stopifnot("Must not provide 'low' or 'high' arguments." = 
              (! hasArg("low") & ! hasArg("high")))
  
  nm_clean <- match.arg(nm) # Validate and match the arguments
  colors <- dplyr::case_when(nm_clean == "blue_orange" ~ list("Blue", "Orange"),
                             nm_clean == "blue_brown"  ~ list("Blue", "Brown"),
                             nm_clean == "blue_flesh"  ~ list("Blue", "Flesh"),
                             nm_clean == "teal_orange" ~ list("Teal", "Orange"),
                             nm_clean == "blue_teal"   ~ list("Blue", "Teal"),
                             nm_clean == "teal_sky"    ~ list("Teal", "Sky"),
                             nm_clean == "sky_green"   ~ list("Sky", "Green"),
                              TRUE                     ~ list("Blue", "Orange"))
  if (is.null(mid)) {
    midcol = "grey90"
  }
  else {
    if (is_color(mid)) {
      midcol = mid
    }
    else {
      midcol = "grey90"
      warning(paste("'mid' parameter", mid, "is not a valid R color",
                    "string. Using default light grey." ))
    }
  }
    ggplot2::scale_color_gradient2(low = CBEP_SEQUENTIAL_ALL[[colors[[1]] ]][[5]], 
                                   mid = midcol, 
                                   high = CBEP_SEQUENTIAL_ALL[[colors[[2]] ]][[5]], 
                                   ...)
}


#' @rdname scale_color_cbep_diverging 
#'  
#' @export
scale_fill_cbep_diverging <-  function(nm = c("blue_orange", "blue_brown", 
                                               "blue_flesh",  "teal_orange",
                                               "blue_teal",  "teal_sky",
                                               "sky_green"),
                                        ...,
                                        mid = NULL) {
  
  stopifnot("Must not provide 'low' or 'high' arguments." = 
              (! hasArg("low") & ! hasArg("high")))
  
  nm_clean <- match.arg(nm) # Validate and match the arguments
  colors <- dplyr::case_when(nm_clean == "blue_orange" ~ list("Blue", "Orange"),
                             nm_clean == "blue_brown"  ~ list("Blue", "Brown"),
                             nm_clean == "blue_flesh"  ~ list("Blue", "Flesh"),
                             nm_clean == "teal_orange" ~ list("Teal", "Orange"),
                             nm_clean == "blue_teal"   ~ list("Blue", "Teal"),
                             nm_clean == "teal_sky"    ~ list("Teal", "Sky"),
                             nm_clean == "sky_green"   ~ list("Sky", "Green"),
                             TRUE                     ~ list("Blue", "Orange"))
  if (is.null(mid)) {
    midcol = "grey90"
  }
  else {
    if (is_color(mid)) {
      midcol = mid
    }
    else {
      midcol = "grey90"
      warning(paste("'mid' parameter", mid, "is not a valid R color string.",
                    "Using default light grey." ))
    }
  }
  ggplot2::scale_fill_gradient2(low = CBEP_SEQUENTIAL_ALL[[colors[[1]] ]][[5]], 
                                mid = midcol, 
                                high = CBEP_SEQUENTIAL_ALL[[colors[[2]] ]][[5]], 
                                ...)
}
