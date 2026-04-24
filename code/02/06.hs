data Coproduct a b = Incl1 a | Incl2 b
x :: Coproduct Int Bool
x = Incl1 3
