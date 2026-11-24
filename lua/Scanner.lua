require("TokenType")

local src
local Tokens = {}
local current = 1
local start

function isAtEnd()
	return current > #src
end

function addToken(token)
	table.insert(Tokens, token)
end

function scanToken()
  addToken(string.sub(src, current, current))
	print("token : " .. Tokens[#Tokens])
	current = current + 1
end

function scanTokens(_src)
	src = _src
	print("parse:" .. src)
	while not isAtEnd() do
		start = current
		scanToken()
	end
end


src = "ASSA"
scanTokens(src)
print (src .. " => " .. table.concat(Tokens, ","))