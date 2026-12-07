require("TokenType")

local src
local Tokens = {}
local current = 1
local start
local line = 1

function isAtEnd()
	return current > #src
end

function advance()
  current = current + 1;
	return string.sub(src,current-1,current-1)
end

function peeknext()
  if current + 1 > #src then
    return "\n"
  end   
  return string.sub(src,current,current)
end


function addToken(tokenType, ps)
  if ps == nil then
      table.insert(Tokens,#Tokens+1,{tokenType,"",tokenType,line})  
  else
      table.insert(Tokens,#Tokens+1,{tokenType,ps,string.sub(src, start,current-1),line})  
  end
	
end

function scanToken()

  -- Literals.
  IDENTIFIER = "id"
  STRING = "string"
  NUMBER = "number"

  c = advance();
  if c == '{' then
    addToken(LEFT_BRACE)
  elseif c == '}' then 
    addToken(RIGHT_BRACE)
  elseif c == ')' then 
    addToken(RIGHT_PAREN)
  elseif c == '(' then 
    addToken(LEFT_PAREN)
  elseif c == ',' then 
    addToken(COMMA)
  elseif c == '.' then 
    addToken(DOT)
  elseif c == '-' then 
    addToken(MINUS)
  elseif c == '+' then 
    addToken(PLUS)
  elseif c == ';' then 
    addToken(SEMICOLON)
  elseif c == '/' then 
    addToken(SLASH)
  elseif c == '*' then 
    addToken(STAR)
  elseif c == '!' then
    if peeknext() == '=' then
      advance()
      addToken(BANG_EQUAL)
    else
      addToken(BANG)
    end 
  elseif c == '<' then
    if peeknext() == '=' then
      advance()
      addToken(LESS_EQUAL)
    else
      addToken(LESS)
    end 
  elseif c == '>' then
    if peeknext() == '=' then
      advance()
      addToken(GREATER_EQUAL)
    else
      addToken(GREATER)
    end 
  elseif c == '=' then
    if peeknext() == '=' then
      advance()
      addToken(EQUAL_EQUAL)
    else
      addToken(EQUAL)
    end 
  elseif c == ' ' or c == '\r'  or c == '\t' then
  elseif c == '\n' then 
    line = line + 1 
  else  
    addToken(STRING, c ) 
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
  if t[1] == 'string' or t[1] == 'number' or t[1] == 'id' then
    print(t[1].." (" .. t[2] .. ")")
  else
    print(t[1])
  end
end

function printTokens()
  for k,v in pairs(Tokens) do
    printToken(v)
  end
end  
src = "{A(S!=S)!A} >= BESSA <= DESA == (1 = = 2)"
scanTokens(src)
printTokens()
local Token = require "Token"
local t1 = Token:new("TYPE1","")
--print(t1:prn())
