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

function isDigit(c)
  return c >= '0' and c <= '9'
end

function isAlfa(c)
  return c >= 'a' and c <= 'z' or c >= 'A' and c <= 'Z'
end

function Number()
  local c
  repeat 
    c = advance();
  until not isDigit(c) or isAtEnd()
  current = current - 1
  return string.sub(src,start,current - 1) 
end

function String()
  local c
  while not isAtEnd() do
    c = advance();
    if c == '"' then
      return string.sub(src,start + 1,current - 2) 
    end   
  end  
  return "UNCLOSED"
end


function Identifier()
  local c
  repeat 
    c = advance();
  until not (isDigit(c) or isAlfa(c)) or isAtEnd()
  current = current - 1
  return string.sub(src,start,current - 1) 
end


function scanToken()
  -- Literals.
  IDENTIFIER = "id"
  STRING = "str"
  NUMBER = "num"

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
  elseif isDigit(c) then
    addToken(NUMBER, Number())  
  elseif c == '"' then
    addToken(STRING, String())  
  elseif isAlfa(c) then
      addToken(IDENTIFIER, Identifier() ) 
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
  if t[1] == STRING or t[1] == NUMBER or t[1] == IDENTIFIER then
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
src = "{A(S!=S)!A} >= \"BESSA\" <= DESA == (123 = = 21)234!\n 123+321\n \"STRING\";"
scanTokens(src)
printTokens()
local Token = require "Token"
local t1 = Token:new("TYPE1","")
--print(t1:prn())
