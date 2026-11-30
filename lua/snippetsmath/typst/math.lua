local utils = require "snippets.functions"
local in_mathzone = utils.in_mathzone
local in_textzone = utils.in_textzone
local ls = require "luasnip"
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
-- local d = ls.dynamic_node
-- local c = ls.choice_node
local fmta = require("luasnip.extras.fmt").fmta
-- local l = require "luasnip.extras".lambda
-- local k = require("luasnip.nodes.key_indexer").new_key

local fs = function(_, snip)
  return snip.captures[1]
end
local fs2 = function(_, snip)
  return snip.captures[2]
end

return {
  s({ trig = "gl" },
    fmta('"GL"_<>(<>)<>', { i(1), i(2), i(0), }),
    { show_condition = in_mathzone }
  ), -- set
  s({ trig = "contra" }, t "quad ↯", { show_condition = in_mathzone }),
}, {
  -- expressions
  s(
    { trig = "([%a%}%d%)]);", regTrig = true, wordTrig = false },
    fmta("<>(<>)<>", { f(fs), i(1), i(0), }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "([∇αβγΓδΔϵεζηθϑΘκλΛμνξΞπΠρσΣτϕφΦχψΨωΩ]);", regTrig = true, wordTrig = false },
    fmta("<>(<>)<>", { f(fs), i(1), i(0), }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "([|%]%}%)])(%w)", regTrig = true, wordTrig = false },
    fmta("<>_<>", { f(fs), f(fs2), }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "(%u)(%l)", regTrig = true, wordTrig = false },
    fmta("<>_<>", { f(fs), f(fs2), }),
    { condition = function() return in_mathzone() and not in_textzone() end }
  ),
  s(
    { trig = "(%a+)(%d)", regTrig = true, wordTrig = false },
    fmta("<>_<>", { f(fs), f(fs2), }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "(%S)'", regTrig = true, wordTrig = false },
    fmta("<>^", { f(fs), }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "(%S)^(-%d)", regTrig = true, wordTrig = false },
    fmta("<>^(<>)<>", { f(fs), f(fs2), i(0), }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "dint" }, {
      t "∫",
      sn(1, { t("_{"), i(1), t("}") }),
      sn(2, { t("^{"), i(1), t("} ") }),
      i(3), t "\\,dx",
      i(0)
    },
    { condition = in_mathzone }
  ),
  s(
    { trig = "int" },
    fmta("∫ <> \\,dx <>", { i(1), i(0) }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "iint" },
    fmta("∬_<> \\,dA <>", { i(1), i(0) }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "iiint" },
    fmta("∭_<> \\,dV <>", { i(1), i(0) }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "oint" },
    fmta("∮_(<>) <> ⋅ d\\vec{r} <>", { i(1), i(2), i(0) }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "oiint" },
    fmta("∯_(<>) <> ⋅ d\\vec{S} <>", { i(1), i(2), i(0) }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "sum" },
    fmta("∑_(<>)^(<>) <>", { i(1), i(2), i(0) }), { condition = in_mathzone }
  ),
  s(
    { trig = "prod" },
    fmta("Π_(<>)^(<>) <>", { i(1), i(2), i(0) }), { condition = in_mathzone }
  ),
  s(
    { trig = "\\U" },
    fmta("⋃_(<>)^(<>) <>", { i(1), i(2), i(0) }), { condition = in_mathzone }
  ),
  s(
    { trig = "-U" },
    fmta("⋂_(<>)^(<>) <>", { i(1), i(2), i(0) }), { condition = in_mathzone }
  ),
  s({ trig = "lim" }, fmta("lim_(<>) <>", { i(1), i(0) }), { condition = in_mathzone }),
  s(
    { trig = "ff" },
    fmta("<> slash <> ", { i(1), i(0) }),
    { condition = in_mathzone }
  ),
  s({ trig = "rr" }, fmta("sqrt(<>)<>", { i(1), i(0) }), { condition = in_mathzone }),
  s(
    { trig = "ss" }, fmta("_(<>)<>", { i(1), i(0), }),
    { condition = in_mathzone }
  ),
  s(
    { trig = "([%w%)%]%}])_-vv", regTrig = true, wordTrig = false },
    fmta("vec(<>)<>", { f(fs), i(0), }),
    { condition = in_mathzone }
  ),
  -- symbols
  s("<|", t "◁ ", { condition = in_mathzone }),
  s("ang", t("∠ "), { condition = in_mathzone }),
  s({ trig = "set" }, fmta("{<>}<>", { i(1), i(0) }), { condition = in_mathzone }), -- set
  s({ trig = "c=" }, t "⊂", { condition = in_mathzone }), -- set
  -- s({ trig = "co" }, fmta("[<>]_<>", { i(1), i(0) }), { condition = in_mathzone }), -- set
  s({ trig = "..." }, t "⋯ ", { condition = in_mathzone }), -- set
  s({ trig = "v..." }, t "⋮ "), -- vdots
  s({ trig = "d..." }, t "⋱ "), -- ddots
  s({ trig = "times" }, t "×"),
  s({ trig = "+-" }, t "±"),
  s({ trig = "-+" }, t "∓"),
  s({ trig = "<=" }, t "≤", { condition = in_mathzone }),
  s({ trig = ">=" }, t "≥", { condition = in_mathzone }),
  s({ trig = "~=" }, t "approx", { condition = in_mathzone }),
  s({ trig = "||" }, t "∥", { condition = in_mathzone }),
  s({ trig = "in" }, t "∈ ", { condition = in_mathzone }),
  s({ trig = "ni" }, t "∉ ", { condition = in_mathzone }),
  s({ trig = "forall", wordTrig = false }, t "∀ ", { condition = in_mathzone }),
  s({ trig = "exists", wordTrig = false }, t "∃ ", { condition = in_mathzone }),
  s({ trig = ",,", wordTrig = false }, t "&"),
  s({ trig = "inf" }, t "∞", { condition = in_mathzone }),
  s({ trig = "ee" }, fmta("e^{<>} <>", { i(1), i(0) }), { condition = in_mathzone }),
  s({ trig = "*" }, t "⋅", { condition = in_mathzone }),
  s({ trig = "BB", wordTrig = false }, t "𝔓 "),
  s({ trig = "UU", wordTrig = false }, t "𝔘 "),
  -- s({ trig = "big|" }, fmta("big|_{<>}^{<>} <>", { i(1), i(2), i(0) }), { condition = in_mathzone }),
  s({ trig = "del" }, t "∇ ", { condition = in_mathzone }),
  s({ trig = "??" }, fmta("\\overset{?}{<>}<>", { i(1), i(0) }), { condition = in_mathzone }),
}
