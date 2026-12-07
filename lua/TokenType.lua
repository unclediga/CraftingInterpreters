n = {
-- Single-character tokens.
LEFT_PAREN = 1,
RIGHT_PAREN = 2,
LEFT_BRACE = 3,
RIGHT_BRACE = 4,
COMMA = 5,
DOT = 6,
MINUS = 7,
PLUS = 8,
SEMICOLON = 9,
SLASH = 10,
STAR = 11,
}  
m = {	
  -- One or two character tokens.
	BANG,
	BANG_EQUAL,
	EQUAL,
	EQUAL_EQUAL,
	GREATER,
	GREATER_EQUAL,
	LESS,
	LESS_EQUAL,

	-- Literals.
	IDENTIFIER,
	STRING,
	NUMBER,

	-- Keywords.
	AND,
	CLASS,
	ELSE,
	FALSE,
	FUN,
	FOR,
	IF,
	NIL,
	OR,
	PRINT,
	RETURN,
	SUPER,
	THIS,
	TRUE,
	VAR,
	WHILE,

	EOF,
}
return n