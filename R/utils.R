
###########################
# CBEP State of the Bay Graphic Defaults for 2026
###########################

# A lightweight package to set up and support Casco Bay Estuary Partnership
# (CBEP) technical graphic standards for the 2026 State of Casco Bay (SoCB)
# report. The package establishes standard fonts, color schemes and themes
# for `ggplot2`  graphics for the report. These standards are based on CBEP's
# updated brand standards from 2025.
#
# Functions included in this package can be called in R Notebooks generating
# graphics for transmittal to the SoCB designer or for use in presentations.
# Editing graphic parameters in this package will affect the look of all (or
# almost all) State of the Bay technical graphics generated after those changes
# are made.
#
#-------------------------------------
## Parameters
#-------------------------------------
# Alter these values to change assignments of graphic features.

#----------------------
# Fonts
#----------------------
FONT_FAMILY_NAME    <-  'Inter'
FONT_PATTERN <- '[Ii]nter'
TITLE_FAMILY_NAME <- "Work Sans"
TITLE_PATTERN <-   "[Ww]ork ?[Ss]ans"
MONO_FAMILY_NAME <- "Roboto Mono"
MONO_PATTERN <- "[Rr]oboto ?[Mm]ono"

#----------------------
# Color Palettes
#----------------------

CBEP_COLORS  <-  c("#0e3455", "#cb6100", "#008975", "#e4c5b1", "#7a5192")
CBEP_COLORS_DRK <-  c("#e8f6fd",  "#e4c5b1", "#fffefa","#cb6100", "#008975")
CBEP_BACKGROUNDS <- list("White" = "#ffffff", 
                         "Shore" = "#fffefa", 
                         "Sky"   = "#e8f6fd")

#----------------------
# Sequential Color Series
#----------------------

CBEP_SEQUENTIAL_ALL=    list(
  "Blue"  = c("#65b8ff", "#5896cb", "#3e76a6", "#245986", "#0e3455"),
  "Brown" = c("#fff2e9", "#e1c9b7", "#d4b095", "#ad8a6f", "#986f50"),
  "Orange"= c("#ffdb7e", "#f6c340", "#fa9f4b", "#e17e23", "#cb6100"),
  "Green" = c("#f2ffe1", "#cedfb9", "#b7cd9d", "#99af7e", "#72845c"),
  "Teal"  = c("#32e8cd", "#2dcbb3", "#1fbba4", "#159f8b", "#008975"),
  "Flesh" = c("#e4c5b1", "#f6c4a3", "#e4a77f", "#cf8b5e", "#b66d49"),
  "Sky"   = c("#e8f6fd", "#ceefff", "#b7e7ff", "#9addff", "#85d6ff"))

CBEP_SEQUENTIAL      <- CBEP_SEQUENTIAL_ALL[1:4]
CBEP_SEQUENTIAL_DARK <- CBEP_SEQUENTIAL_ALL[7]

# "Dark" colors from the reversed color gradients, to help with diverging 
# palettes and gradients
DARK_SKY   <- "#85d6ff"
DARK_FLESH <- "#b66d49"

#----------------------
# Internal Utility Functions
#----------------------

#' Utilities for working with colors represented as strings.
#' 
#' A small collection of utilities that simplify work with hex colors.
#' 
#' `is_color()` is a a nifty utility borrowed from 
#' \href{here}{https://stackoverflow.com/questions/13289009/check-if-character-string-is-a-valid-color-representation}
#' that does what is says on the tin.  If the input is a string that can
#' be interpreted by R as a valid color, it returns "True", otherwise
#' "false".
#' 
#' `is_hex_color()` is more restrictive.  It encapsulates a REGEX that
#' returns `TRUE` only for colors formatted as valid (six character) hex
#' strings.
#' 
#' `hex2hcl()` converts a valid hex string to a `colorspace` color
#' object of type `polarLUV`, also called the HCL  or "Hue, Chroma and
#' Luminance" color space. HCL is a close match for how humans perceive
#' color. `colorspace` provides utilities for generating uniformly
#' spaced colors in HCL, but you need HCL colors to get started.
#'
#' @param str a vector of strings that may or may not be valid R colors.
#' 
#' @returns Boolean vector of length corresponding to input (`is_color()` and 
#' `is_hex_color()`) or a vector of S4 color objects of the same length as the
#' input.
#'  
#' @examples
#'   is_color(c("#AABBCC", "AABBCC", "blue"))
#'   is_hex_color(c("#AABBCC", "AABBCC", "blue"))
#'   
#' @export
is_color <- function(str) {
  sapply(str, function(X) {
    tryCatch(is.matrix(col2rgb(X)), 
             error = function(e) FALSE)
  })
}
#'
#' @rdname is_color
#' 
#' @export
is_hex_color <- function(str) {
  grepl("^#[a-fA-F0-9]{6}", str)
}
#' @rdname is_color
#' 
#' @export
hex2hcl <- function(str) {
  stopifnot("All colors must be a valid hex string." = 
              all(is_hex_color(str)))
  hcl = as(colorspace::hex2RGB(str), "polarLUV")
  return(hcl)
}

