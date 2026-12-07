local tk = require("TokenType")

local src
local Tokens = {}
local current = 1
local start
local line

function isAtEnd()
	return current > #src
end

function advance()
  current = current + 1;
	return string.sub(src,current-1,current-1)
end

function addToken(token)
	table.insert(Tokens, token)
end

function scanToken()
  
  c = advance();
  if c == '{' then
    addToken({tk.LEFT_BRACE,c,'',current-1})
  elseif c == '}' then 
    addToken({tk.RIGHT_BRACE,c,'',current-1})
  else  
    addToken({100,c,nil,nil}) 
	end
  
end

function scanTokens(_src)
	src = _src
	print("parse:" .. src)
	while not isAtEnd() do
		start = current
		scanToken()
	end
end

function printToken(t)
  print("token{".. table.concat(t,',') .. "}")
end

function printTokens()
  for _,v in pairs(Tokens) do
    printToken(v)
  end
end  
src = "{ASSA}"
--scanTokens(src)
--printTokens()
local Token = require "Token"
local t1 = Token:new("TYPE1","")
print(t1:prn())
