
#---------------------
# Sequential Colors
#---------------------
#
#' Sequential Color Options for CBEP Graphics
#' 
#' CBEP's Brand Guidelines provide seven five-color sequences for depicting
#' quantitative data. Grimm and Grove, which developed these color sequences,
#' recommends using light colors for low values and dark colors for high values.
#' These palettes are each listed in light to dark order to make that easier.
#'
#' Detailed analysis of these sequences shows that they are not all equally
#' good in terms of separation of colors according to luminance (which matters
#' for photocopies of color figures) or separation of nearby colors for color
#' blind viewers. 
#' 
#' The four gradients available through `scale_color_cbep_sequential()` and
#' `scale_fill_cbep_sequential()` generally work well for all viewers. That
#' includes the "Blue", "Brown", "Orange", and "Green" gradients. The other
#' three palettes ("Teal", "Flesh", or "Sky") may offer poor color separation to
#' some viewers, so are not available through these functions.
#'
#' The "Sky" gradient includes lighter colors, with slightly less perceptual
#' separation among colors. Because of its generally lighter colors, however, it
#' may be useful against a darker background. It is available via separate color
#' scale functions, `scale_color_cbep_sequential_drk()` and
#' `scale_fill_cbep_sequential_drk()`.
#'
#' Names of the sever different color gradients are capitalized to distinguish 
#' them from R's#' standard color names.
#' 
#' @param nm Character. One of "Blue", "Brown", "Orange", "Green",
#'   "Teal", "Flesh", or "Sky", selecting which of the seven available color
#'   gradients you want.
#' @param ... Additional arguments passed to `scale_color_manual()` or 
#'   `scale_fill_manual()`.
#' @returns A length five vector containing (string) hex codes for five closely 
#'          related colors ordered from lightest to darkest. 
#' @examples
#'     cbep_sequential()
#'     
#'     df <- data.frame(x = 1:25, y = (1:25)^2-3*(1:25)+2, 
#'                      col = rep(c("A","B","C","D","E"), each = 5))
#'     ggplot2::ggplot(df, ggplot2::aes(x=x, y=y, color  = col))+
#'     ggplot2::geom_point() +
#'     scale_color_cbep_sequential("Blue")
#'     
#' @export
cbep_sequential <- function(nm = c("Blue", "Brown", "Orange", "Green",
                                      "Teal", "Flesh", "Sky")) {
    nm_clean <- match.arg(nm) # Validate and match the arguments
    CBEP_SEQUENTIAL_ALL[[nm_clean]]
}

#' @rdname cbep_sequential 
#'  
#' @export
scale_color_cbep_sequential <-  function(nm = c("Blue", "Brown", 
                                                "Orange", "Green"),
                                         ...) {
  nm_clean <- match.arg(nm) # Validate and match the arguments
  ggplot2::scale_color_manual(values = CBEP_SEQUENTIAL[[nm_clean]], ...)
}

#' @rdname cbep_sequential 
#'  
#' @export
scale_fill_cbep_sequential <-  function(nm = c("Blue", "Brown", 
                                              "Orange", "Green"),
                                        ...) {
  nm_clean <- match.arg(nm) # Validate and match the arguments
  ggplot2::scale_fill_manual(values = CBEP_SEQUENTIAL[[nm_clean]], ...)
}

#' @rdname cbep_sequential 
#'  
#' @export
scale_color_cbep_sequential_dk <-  function(nm = "Sky", ...) {
  nm_clean <- match.arg(nm)
  ggplot2::scale_color_manual(values = CBEP_SEQUENTIAL_DARK[[nm_clean]], ...)
}

#' @rdname cbep_sequential
#'  
#' @export
scale_fill_cbep_sequential_dk <-  function(nm = "Sky", ...) {
  nm_clean <- match.arg(nm) # Validate and match the arguments
  ggplot2::scale_fill_manual(values = CBEP_SEQUENTIAL_DARK[[nm_clean]], ...)
}

#--------------------------
# Color Sequence Generator
#--------------------------

#' Generate Uniform Color Sequences in HCL space
#' 
#' Functions that generate palettes of equally spaced colors in HCL
#' space for sequential colors.  `sequence_generator()` generates a
#' color sequence based on any two endpoint colors.
#' `cbep_color_generator()` produces sequences based on two color
#' extremes drawn from one of CBEP's named color sequences.
#' 
#'
#' @param nm Character. One of "Blue", "Brown", "Orange", "Green",
#'   "Teal", "Flesh", or "Sky".
#' @param col1 A valid color as a hex string. One end of the color
#'        sequence.
#' @param col2 A valid color as a hex string. The other end of the 
#'        sequence.
#' @param n_steps A numerical value describing how many colors you need. 
#'        If not an integer, will be rounded down to the nearest whole 
#'        number.
#'
#' @returns
#' A vector of hex color strings that can be passed to `ggplot2` scale functions.
#' @export
#'
#' @examples
#' (pal <- sequence_generator(cbep_sequential("Orange")[1],
#'                            cbep_sequential("Orange")[5],
#'                            8))
#'
#' df <- data.frame(x = 1:8, 
#'                  y = (1:8)^2 + rnorm(8,0,0.5), 
#'                  group = LETTERS[1:8])
#' ggplot2::ggplot(df, ggplot2::aes(x = x, y = y, color = group)) +
#'   ggplot2::geom_point(size = 3) +
#'    ggplot2::scale_color_manual(values = pal)
#'    
sequence_generator <- function(col1 = CBEP_SEQUENTIAL["Blue",1], 
                               col2 = CBEP_SEQUENTIAL["Blue",5],
                               n_steps = 8) {

  stopifnot("All colors must be a valid hex string." = 
              all(is_hex_color(col1)) & all(is_hex_color(col2)))
  stopifnot('"n_steps" must be numeric.' = is.numeric(n_steps))
  n_steps <- as.integer(n_steps)
  if (n_steps > 10) {
    warning(paste("More that 10 steps requested for a color sequence.",
                  "Colors may be difficult to tell apart."))
  }
  hcl1 <- colorspace::coords(hex2hcl(col1))
  hcl2 <- colorspace::coords(hex2hcl(col2))
  pal <- colorspace::sequential_hcl(n = n_steps,
                        h = c(hcl1[1,"H"], hcl2[1,"H"]),
                        c = c(hcl1[1,"C"], hcl2[1,"C"]),
                        l = c(hcl1[1,"L"], hcl2[1,"L"]))
  return(pal)
}

#' @rdname sequence_generator
#' 
#' @export
cbep_sequence_generator <- function (nm = c("Blue", "Brown", "Orange", "Green",
                                            "Teal", "Flesh", "Sky"),
                                     n_steps = 8) {
  nm_clean <- match.arg(nm) # Validate and match the arguments
  pal = sequence_generator(cbep_sequential(nm_clean)[1],
                           cbep_sequential(nm_clean)[5],
                           n_steps)
  return(pal)
}
                                     