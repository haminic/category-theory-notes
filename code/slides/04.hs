data MyCoproduct a b = MyLeft a | MyRight b
x, y :: MyCoproduct Int Bool
x = MyLeft 4
y = MyRight False
