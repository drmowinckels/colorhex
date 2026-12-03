describe("network getters", {
  it("return NULL instead of erroring when color-hex refuses the request", {
    forbidden <- httr2::response(status_code = 403)
    httr2::with_mocked_responses(function(req) forbidden, {
      suppressMessages({
        expect_message(expect_null(get_popular_colors()), "Cannot connect")
        expect_null(get_color("#470f0f"))
        expect_null(get_latest_palettes())
        expect_null(get_palette(103107))
        expect_null(get_popular_palettes())
      })
    })
  })
})

describe("colorhex_available()", {
  it("is FALSE when the site refuses the request", {
    httr2::with_mocked_responses(function(req) httr2::response(status_code = 403), {
      expect_false(colorhex_available())
    })
  })

  it("is TRUE when the site answers", {
    httr2::with_mocked_responses(function(req) httr2::response(status_code = 200), {
      expect_true(colorhex_available())
    })
  })
})
