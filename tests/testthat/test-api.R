describe("network getters", {
  it("return NULL instead of erroring when color-hex refuses the request", {
    forbidden <- httr2::response(status_code = 403)
    httr2::with_mocked_responses(function(req) forbidden, {
      expect_null(get_popular_colors())
      expect_null(get_color("#470f0f"))
      expect_null(get_latest_palettes())
      expect_null(get_palette(103107))
      expect_null(get_popular_palettes())
    })
  })
})
