
#---------------------
## Fonts
#---------------------

#' CBEP Preferred Fonts
#'
#' Set up R to use CBEP preferred font families.
#'
#' The `load_cbep_fonts()` function loads CBEP preferred font families
#' for graphics. The function will try to import related fonts,
#' reporting an error if no members of the font family can be imported.
#' The function loads related fonts to make them available for use in R.
#' Finally, it sets a default font for text geoms and annotations in
#' `ggplot2`.
#' 
#' The current CBEP Graphics font family is Inter.  The current Title
#' family is Work Sans.
#'
#' @examples
#'     load_cbep_fonts()
#'
#' @export
load_cbep_fonts <- function() {
  # print('Starting  function')
  # Test if the primary font is already installed in `extrafont` font
  # database. If not, try to install it.
  if (! any(grepl(FONT_PATTERN, extrafont::fonts()))) {
    tryCatch(extrafont::font_import(pattern = FONT_PATTERN, prompt=FALSE),
             error=function (e) {warning(paste('Font', FONT_FAMILY_NAME,
                                               'could not be imported.',
                                               'Please install font in',
                                               'your system.'))}
    )
  }
  
  # Test if the title font is already installed in `extrafont` font
  # database. If not, try to install it.
  if (! any(grepl(TITLE_PATTERN, extrafont::fonts()))) {
    tryCatch(extrafont::font_import(pattern = TITLE_PATTERN, prompt=FALSE),
             error=function (e) {warning(paste('Font', TITLE_FAMILY_NAME,
                                               'could not be imported.',
                                               'Please install font in',
                                               'your system.'))}
    )
  }
  
  # Test if the Mono font is already installed in `extrafont` font
  # database. If not, try to install it.
  if (! any(grepl(MONO_PATTERN, extrafont::fonts()))) {
    tryCatch(extrafont::font_import(pattern = MONO_PATTERN, prompt=FALSE),
             error=function (e) {warning(paste('Font', MONO_FAMILY_NAME,
                                               'could not be imported.',
                                               'Please install font in',
                                               'your system.'))}
    )
  }
  # don't need all devices. `'win'` is most important. We don't use
  # postscript and we don't need PDF because we produce output with a
  # direct call to The `cairo` device. We use "all" for compatibility on
  # other systems and for other uses.
  extrafont::loadfonts(device = "all", quiet = TRUE)
  
  # So any text added to plots uses the primary theme font
  ggplot2::update_geom_defaults("text", list(family=FONT_FAMILY_NAME))  
}

#' Check if CBEP Font Families are in the Font Table
#' 
#' Thin wrapper around `extrafont`'s `fonts()` function to check if the 
#' three designated CBEP fonts are available in the font table. This is
#' largely useful to help diagnose font import problems.
#' 
#' @param nm Character. One of "Inter", "Work Sans", or "Roboto Mono", 
#' the three CBEP theme fonts. Which font do you want to check?
#'
#' @export
check_cbep_font <- function(nm = c("Inter", "Work Sans", "Roboto Mono")) {
  nm_clean <- match.arg(nm)
  any(grepl(nm_clean, extrafont::fonts()))
}