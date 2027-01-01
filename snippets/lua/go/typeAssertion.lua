local ls = require('luasnip')
local s = ls.snippet
local f = ls.function_node
local i = ls.insert_node
local d = ls.dynamic_node
local sn = ls.snippet_node
local fmt = require('luasnip.extras.fmt').fmt

local function parse_suffix(suffix)
  if suffix:sub(1, 2) == 'if' then
    local rest = suffix:sub(3)
    local separate = rest:sub(-1) == '?'
    if separate then
      rest = rest:sub(1, -2)
    end
    local negated = rest:sub(1, 1) == '!'
    if negated then
      rest = rest:sub(2)
    end
    if not rest:match('^[%w_]+$') then
      return nil
    end
    return { name = rest, negated = negated, separate = separate, check = true }
  end
  if not suffix:match('^[%w_]+$') then
    return nil
  end
  return { name = suffix, negated = false, separate = false, check = false }
end

return {
  s(
    {
      trig = '(.+%.%(.+%)[%S]*)%.([%w_!?]+)',
      regTrig = true,
      hidden = false,
      condition = function(_, _, captures)
        return parse_suffix(captures[2] or '') ~= nil
      end,
    },
    fmt('{indent}{prefix}{var}, {ok} := {expression}{tail}', {
      indent = f(function(_, snip)
        return (snip.captures[1] or ''):match('^(%s*)')
      end),
      prefix = f(function(_, snip)
        local parsed = parse_suffix(snip.captures[2])
        return parsed.check and not parsed.separate and 'if ' or ''
      end),
      var = i(1, 'v'),
      ok = f(function(_, snip)
        return parse_suffix(snip.captures[2]).name
      end),
      expression = f(function(_, snip)
        return (snip.captures[1] or ''):match('^%s*(.*)')
      end),
      tail = d(2, function(_, snip)
        local parsed = parse_suffix(snip.captures[2])
        if not parsed.check then
          return sn(nil, {})
        end
        local ind = (snip.captures[1] or ''):match('^(%s*)')
        local cond_var = (parsed.negated and '!' or '') .. parsed.name
        local template = parsed.separate
            and '\n{indent}if {cond} {{\n{indent}\t{todo}\n{indent}}}'
          or '; {cond} {{\n{indent}\t{todo}\n{indent}}}'
        return sn(nil, fmt(template, {
          indent = f(function()
            return ind
          end),
          cond = f(function()
            return cond_var
          end),
          todo = i(1),
        }, { trim_empty = false }))
      end),
    })
  ),
}
