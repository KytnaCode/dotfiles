local ls = require('luasnip')
local fmta = require('luasnip.extras.fmt').fmta
local s = ls.snippet
local i = ls.insert_node

return {
  s(
    'main',
    fmta(
      [[
  int main(int argc, char *argv[]) {
    <>
  }
  ]],
      {
        i(0),
      }
    )
  ),
  s(
    'mainv',
    fmta(
      [[
      int main(void) {
        <>
      }
      ]],
      {
        i(0),
      }
    )
  ),
}
