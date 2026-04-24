(.) g f = \x -> g (f x)
-- or alternatively, with pattern matching:
-- (.) g f x = g (f x), or
-- g . f = \x -> g (f x), or
-- (g . f) x = g (f x)
