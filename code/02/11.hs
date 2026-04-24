uncurry :: (a -> (b -> c)) -> ((a, b) -> c)
uncurry h (a, b) = h a b
