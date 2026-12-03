# Get palettes from id

Get palette information from www.color-hex.com based on the palette id
(can be found in the url)

## Usage

``` r
get_palette(id)
```

## Arguments

- id:

  numeric id of a palette

## Value

data.frame with palette information

## Examples

``` r
if (FALSE) { # colorhex_available()
get_palette(103107)

# Lookup multiple palettes
id <- c(103161, 103107)
get_palette(id)
}
```
