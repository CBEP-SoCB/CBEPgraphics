# CBEP Graphics Package

<img src="man/figures/logo.png" align="right" alt="" />

A lightweight package to set up and support Casco Bay Estuary Partnership
(CBEP) technical graphic standards for the 2026 State of Casco Bay (SoCB)
report. The package establishes standard fonts, color schemes and themes
for `ggplot2`  graphics. These standards are based on CBEP's
updated brand standards from 2025.

Functions included in this package can be called in R Notebooks generating
graphics for transmittal to the SoCB designer or for use in presentations.
Editing graphic parameters in this package will affect the look of all (or
almost all) State of the Bay technical graphics generated after those changes
are made.

The *State of Casco Bay* report takes a deep dive into status and trends in
health of Maine's Casco Bay and the Casco Bay watershed, in Maine. The report is
based on data sourced from federal and state sources as well as data gathered by
local partners. Topics range from analysis of 80 years of weather data from the
Portland (Maine) jetport and ridership on the Casco Bay Ferries to analysis of
changes in coastal habitat and water quality. Past State of Casco Bay reports
have relied on close to fifty data sources to provide an overview of
the Bay's condition. For further information on State of Casco Bay report, go
the the Casco Bay Estuary Partnership [website](https://cascobayestuary.org).

# Installing `CBEPgraphics`
## Install `devtools`
If you have not already installed the `devtools`package, you will need to do so.
On the R Command Line, enter

`install.packages("devtools")`

Alternatively, you can use the GUI menus in RStudio:

`Tools -> Install Packages... `

Then select the `devtools` package from  the enormous list of packages available
on CRAN, and the package will be installed.

## Install Package
To install a package of interest from GitHub, you need to specify both the
"Author" and the "Package".  If you have a URL to the GitHub Repo, the form of
that URL is `https://github.com/<Author>/<Package>`, so you have all the
information you need.

```	
library(devtools)
install_github("CBEP-SoCB/CBEPgraphics")
```

Or, alternatively, if you want to avoid polluting your search path with an
unnecessary environment associated with `devtools`, you can accomplish the same
thing with the following.

```
devtools::install_github("CBEP-SoCB/CBEPgraphics")
```

## Installing Fonts
A small warning -- R integration with fonts is a bit tricky.

The `CBEPgraphics` package depends on availability of the `Inter` and `Work
Sans` font families. For the font functions to work, these two families of fonts
must be available on your computer, and the font must be separately registered
in the R font database which is managed by the `extrafont` package (on which
this package depends).

The 'Inter' font is a free Google font available 
[here](https://fonts.google.com/specimen/Inter). Work Sans is available 
[here](https://fonts.google.com/specimen/Work+Sans). Download the font family,
then install the fonts on your computer. Instructions for installing fonts vary
by operating system.

`CBEPgraphics` checks whether the `Inter` and `Work Sans` font families have been
imported into the `extrafont` R fonts database via the `load_cbep_fonts()` 
function. If the fonts have not yet been imported into the font database, 
it will attempt to do so.

If you plan to use other fonts in R (or if the `load_cbep_fonts()` function 
fails), you may want to run the following command, which installs all available 
fonts to the `extrafont` font database thus making them available in R.

```
install.packages("extrafont")
extrafont::font_import()
```

Loading all fonts on your system into the font database can be time consuming. 
Also, calling the font import process this way without parameters involves 
responding to an interactive prompt, so it must be run in an interactive 
environment, and not called from within a Markdown document. See the `extrafont`
documentation for details.

# Package Contents
The workhorse functions include:

*  `cbep_colors()`,  
*  `cbep_backgrounds()`,  
*  `load_cbep_fonts()`,  
*  `theme_cbep()`,  
*  `set_cbep_default_theme()`, and
*   multiple `scale_color_cbep_...()` and `scale_fill_cbep_...()` functions
    
## Colors
The simple color function returns a vector of five colors (as hex strings) that
relate to CBEP design standards. It is  intended principally for use in maps
and qualitative data displays. The background function provides access to three
light colors, principally for use as backgrounds.   

`cbep_colors()`, (not`cbep_colors`) can be passed to many `geoms` (as a mapping) 
or to color and fill scales as is. Alternatively, specific colors can be passed
to a geom as by indexing.

Several functions provide simplified access to color sequences and gradients 
based on the CBEP brand colors. These are based on `ggplot2` color and fill
scale functions, and follow the `scale_color_cbep_...()` and
`scale_fill_cbep_...()` patterns.

## Fonts
The font function checks to see if necessary fonts are loaded into the R font
database and installs and loads them as necessary. The primary font used in 
graphics in SoCB is Inter, while titles in the CBEP theme are based on the 
Work Sans font. Font handling in the package depends on the `extrafont` package.  

> Chang W (2023). _extrafont: Tools for Using Fonts_.
> doi:10.32614/CRAN.package.extrafont
> <https://doi.org/10.32614/CRAN.package.extrafont>,
> R package version 0.19, <https://CRAN.R-project.org/package=extrafont>.

## Themes
The theme functions create a theme for use with ggplot graphics. The theme is
based on `theme_tufte()` from the `ggthemes` package. `theme_tufte()` is
modified to use the CBEP preferred fonts (Inter and Work Sans, at this writing),
increase the size of the base font slightly, and provide slightly more breathing
room for axis titles.

The first theme function just defines the theme, and can be used as a drop-in
for any other ggplot theme. The second function establishes that theme as the
ggplot default theme, so you don't have to specify that for each graphic in a
script or markdown file.

These two functions require both `ggplot2` and `ggthemes` to be available.

> H. Wickham. ggplot2: Elegant Graphics for Data Analysis.
> Springer-Verlag New York, 2016.

> Arnold J (2024). _ggthemes: Extra Themes, Scales and Geoms for 'ggplot2'_. 
> doi:10.32614/CRAN.package.ggthemes
> <https://doi.org/10.32614/CRAN.package.ggthemes>,
> R package version 5.1.0, <https://CRAN.R-project.org/package=ggthemes>.
