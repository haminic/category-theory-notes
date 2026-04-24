h :: Either a b -> c
h (Left a) = foo a
h (Right a) = bar a
