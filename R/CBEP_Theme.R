#----------------------
# Themes
#----------------------

#' CBEP Graphic Theme
#'
#' A theme for use with ggplot2 graphics based on `theme_tufte()`.
#'
#' The `theme_cbep()` graphic theme is a minimalist design based on
#' `theme_tufte()`. The principal change is that `theme_cbep()` uses the
#' preferred CBEP fonts, currently Inter, for text elements, and CBEP's
#' preferred title font, Work Sans, for title elements. By default it
#' also increases the size of all text slightly and increases the
#' spacing between axis titles and axis labels a small amount.
#'
#' @param base_size Integer. Base font size for graphic text. Defaults
#'   to 16 point. Text components in ggplot2 graphics will be scaled
#'   relative to (and usually smaller than) this font size.
#' @param base_family String. Name of an available font family. Defaults
#'   to the preferred CBEP font, currently Inter.
#' @param header_family Name of an available font family. Defaults to
#'   the preferred CBEP title font, currently Work Sans.
#' @param ... Other theme parameters, passed to `theme_tufte()`.
#' 
#' @examples
#'  load_cbep_fonts()
#'  
#'  thm <- theme_cbep()
#'  thm$title
#' 
#' df <- data.frame(x = 1:20, y = rnorm(20, 0,5) + ((1:20)-10)^2)
#' ggplot2::ggplot(df, ggplot2::aes(x = x, y =y)) +
#'   ggplot2::geom_point() +
#'   theme_cbep() +
#'   ggplot2::ggtitle("Demo Plot for theme_cbep()")
#'    
#' @export
theme_cbep <- function(base_size=12,
                       base_family=FONT_FAMILY_NAME,
                       header_family = TITLE_FAMILY_NAME,
                       ...)  {
  thm <- ggthemes::theme_tufte(base_size=base_size, 
                               base_family=base_family, 
                               ...)
  
  thm <- thm  +
    ggplot2::theme(text = ggplot2::element_text(color = cbep_colors()[1]),
                   title = ggplot2::element_text(family = header_family,
                                        color = cbep_colors()[1]),
                   
                   
                   # I like a little more spacing between titles and axis text
                   axis.title.x.bottom = ggplot2::element_text(margin = ggplot2::margin(t = base_size * 0.75, r = 0, 
                                                               l = 0, b = 0)),
                   axis.title.y.left = ggplot2::element_text(margin = ggplot2::margin(t = 0, r = base_size * 0.75, 
                                                               l = 0, b = 0)),
                   axis.title.x.top = ggplot2::element_text(margin = ggplot2::margin(t = 0, r = 0, 
                                                                      l = 0, b = base_size * 0.75)),
                   axis.title.y.right = ggplot2::element_text(margin = ggplot2::margin(t = 0, r = 0, 
                                                                      l = base_size * 0.75, b = 0)),
                   
                   # I prefer a centered plot title, spaced a little further
                   # from the plot area.
                   plot.title = ggplot2::element_text(hjust = 0.5, 
                                             margin = ggplot2::margin(t = 0, r = 0, 
                                                             l = 0, 
                                                             b = base_size * 1.25)),
                   # Finally, IF we want a colored background or an outline for 
                   # the plot, it looks better with more space.
                   plot.margin = ggplot2::margin(t = base_size, r = 0.75 * base_size, 
                                        l = 0.75 * base_size, b = 0.75* base_size))
  
  # Some items that inherit from text have their colors established by
  # theme_grey(). I'm undoing that. `%+replace%` replaces the entire
  # `axis.text` element of the theme.  Other aspects and all the theme elements than 
  # inherit from it.
  thm <- thm %+replace% 
    ggplot2::theme(axis.text = ggplot2::element_text(size = ggplot2::rel(0.8), color = NULL))
  
  return(thm)
}

#' @rdname theme_cbep
#'
#' @export
set_cbep_default_theme <- function (base_size=12,
                                    base_family=FONT_FAMILY_NAME,
                                    header_family = TITLE_FAMILY_NAME) {
  ggplot2::theme_set(theme_cbep(base_size = base_size,
                                base_family = base_family,
                                header_family = header_family))
}

