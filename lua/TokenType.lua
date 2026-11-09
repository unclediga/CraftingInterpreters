tt = {	
  -- Single-character tokens.
	[1] = "LEFT_PAREN", [2] = "RIGHT_PAREN", LEFT_BRACE, RIGHT_BRACE, COMMA, DOT, MINUS, PLUS, SEMICOLON, SLASH, STAR,

	-- One or two character tokens.
	BANG, BANG_EQUAL, EQUAL, EQUAL_EQUAL, GREATER, GREATER_EQUAL, LESS, LESS_EQUAL,

	-- Literals.
	IDENTIFIER, STRING, NUMBER,

	-- Keywords.
	AND, CLASS, ELSE, FALSE, FUN, FOR, IF, NIL, OR, PRINT, RETURN, SUPER, THIS, TRUE, VAR, WHILE,

	EOF
}

require "dbg"
print_tbl(tt)

return tt