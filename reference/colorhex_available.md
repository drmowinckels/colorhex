# Is color-hex.com reachable?

Checks whether the color-hex website can currently be reached. The site
intermittently refuses programmatic clients outright, in which case
being online is not enough for the retrieval functions to work. Used to
guard examples and tests.

## Usage

``` r
colorhex_available()
```

## Value

\`TRUE\` if the site answers with a non-error status, \`FALSE\`
otherwise

## Examples

``` r
colorhex_available()
#> [1] FALSE
```
