h :: Either a b -> c
h eab = case eab of
  Left a -> foo a
  Right b -> bar b
