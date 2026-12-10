local t1 = { }

t1.prn = function(t)  
  local dsc = "table {" .. "\n"
  for k,v in pairs(t) do
    if type(v) ~= "function" then
      dsc = dsc .. "  " .. k .." = " ..v .. "\n"
    end
  end
  return dsc .. "}"
end  

t1.new = function(t,  type, obj, lexeme, line)  
  return setmetatable(
    { 
      ["type"] = type,
      ["object"] = obj,
      ["lexeme"] = lexeme,
      ["line"] = line
    },
    {
      __index=t1
    }
  )
end  

return t1

--[[
print(t1:prn())

local a =  setmetatable({ }, {__index = t1, __tostring = function() return "hello!" end } )
a.type = 'undef'
a.lexeme = 'undef'
a.literal = 'null'
a.line = 0
print(a:prn())

local t2 = t1:new("type1", "lex1")
print(t2)
print(t2:prn())
t2 = t1:new("type2", "lex2")
print(t2)
print(t2:prn())
]]