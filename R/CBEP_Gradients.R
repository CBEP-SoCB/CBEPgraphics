
#----------------------
## Gradients
#---------------------

#' Default Color Gradients for CBEP Graphics
#'
#' Seven continuous color gradients for depicting quantitative values, based 
#' on CBEP's Brand colors.
#' 
#' These functions generate color gradients based on `ggplot2`'s
#' `scale_color_gradient()` and `scale_fill_gradient()` functions. They are
#' thin wrappers around those functions, just with a convenient way to specify
#' the preferred CBEP color sequences by name. The seven named color gradients
#' are: "Blue", "Brown", "Orange", "Green", "Teal", "Flesh", and "Sky".
#' 
#' CBEP's Brand Guidelines provide seven discrete color sequences, but when those
#' are used to generate color gradients (e.g., using `scale_fill_gradientn()`,
#' the non uniformity of perceptual distance among colors in those scales
#' make the gradients less pleasing. Gradients produced based only with the 
#' light and k endpoints of those sequences are perceptually more consistent.
#' 
#' @param nm One of "Blue", "Brown", "Orange", "Green", "Teal", "Flesh", or
#'  "Sky", the names for major CBEP colors and color sequences.
#' 
#' @returns A color gradient for use with `ggplot2` graphics. 
#' 
#' @export
scale_color_cbep_gradient <-  function(nm = c("Blue", "Brown", "Orange", 
                                              "Green", "Teal", "Flesh", "Sky"),
                                        ...) {
  nm_clean <- match.arg(nm) # Validate and match the arguments
  
  low  <- CBEP_SEQUENTIAL_ALL[[nm_clean]][1]
  high <- CBEP_SEQUENTIAL_ALL[[nm_clean]][5]

  ggplot2::scale_color_gradient(low = low, 
                                 high = high, ...)
}

#' @rdname scale_color_cbep_gradient
#' @export
scale_fill_cbep_gradient <-  function(nm = c("Blue", "Brown", "Orange", 
                                              "Green", "Teal", "Flesh", "Sky"),
                                       ...) {
  nm_clean <- match.arg(nm) # Validate and match the arguments
  low  <- CBEP_SEQUENTIAL_ALL[[nm_clean]][1]
  high <- CBEP_SEQUENTIAL_ALL[[nm_clean]][5]
  
  ggplot2::scale_fill_gradient(low = low, 
                                high = high, ...)
}