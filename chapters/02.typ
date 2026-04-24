#import "../preamble.typ": *

= Universal constructions

== Universal constructions

A _universal construction_ are objects within a category subject to a universal rule, such that any object with such universal property is unique up to an isomorphism.

== Terminals and initials

=== Terminal objects

#def-box[
  Let $cal(C)$ be a category. An object $1$ in $cal(C)$ is called a _terminal object_ if for every object $a$, there is a unique morhism $!_a colon a -> 1$.
]

For example, in $Set$, any set with a cardinality of $1$ is a terminal object---there is one and only one function (morphism) from any set (object) to it.

Another example is that in a partially-ordered set (a _poset_), the preorder obtained from it will have a terminal object if it has a largest element.

Recall the analogy in $Set$ with how we defined a generalized element. Notice that the "canonical" element can be obtained by looking at generalized elements of shape $underline(1)$, or generally, any terminal set (set of size $1$). We then have this general notion:

#def-box[
  Let $cal(C)$ be a category with a terminal object $1$. A _global element_ of an object $a$ is a morphism $1 -> a$.
]

In $Hask$, a terminal object is essentially just any type with one single possible term. We may define our own terminal object type like this:

#code-box("02/01.hs")

But the "canonical" terminal object is called the _unit type_, which has type #code("()") and constructor #code("()").

We may also define the unique morphism (in $Hask$, function) as follows:

#code-box("02/05.hs")

=== Initial objects

Now, with terminal objects being an object that any other object points to, we may also have the other direction:

#def-box[
  Let $cal(C)$ be a category. An object $0$ in $cal(C)$ is called an _initial object_ if for every object $a$, there is a unique morhism $!_a colon 0 -> a$.
]

In $Set$, the empty set ($emptyset$) is an initial object---there is only one function (the empty function) from the empty set to any other set.

We may see that the terminal and the initial have this sort of "opposite" feel to them. To put formally, a terminal in $cal(C)$ will be an initial in $cal(C)^"op"$ and vice versa. In fact, any universal construction will have a _co_ construction that is derived from reversing all the arrows in the universal construction definition. Particularly, we see that a terminal has a sort of "maping-in" property. Such objects are called _limits_. On the other hand, an initial has a "mapping-out" property. Objects with such property are called _colimits_.

In $Hask$, an initial object is a type with zero terms. We can define one like this:

#code-box("02/02.hs")

However, the canonical one is the #code("Void") type in the prelude.

The unique function is also defined in the prelude, called #code("absurd :: Void -> a").

== Products and coproducts

=== Products

In $Set$, we have the cartesian product which refers to a "pair" from two given sets. Now we generalize that notion of pairing to any category.

Notice that the cartesian product has this mapping-in property: given any funtion $f colon A -> X times Y$, we may find two other functions $f_X colon A -> X$ and $f_Y colon A -> Y$ to describe $f = (f_X, f_Y)$.

#def-box[
  Let $x$ and $y$ be objects in a category $cal(C)$. A _product_ of $x$ and $y$ consists of three things:
  - an object, denoted $x times y$ and
  - two morphisms $pi_1 colon x times y -> x$ and $pi_2 colon x times y -> y$.
  These should also have the universal property that for any other object, say $a$, with the same construct as the above, there exists a unique morphism $h colon a -> x times y$.

  #cat-diagram(
    $
      & a catedge("ddl", "-|>", f, bend: #(-30deg))
      catedge("ddr", "-|>", g, bend: #(30deg))
      catedge("d", "--|>", h) \
      & x times y catedge("dl", "-|>", pi_1)
      catedge("dr", "-|>", pi_2) \
      x & & y
    $
  )

  (The diagram is commutative. That is, any two paths lead to the same morphism. In this case, when we say the diagram above is commutative, it means that $pi_1 compose h = f$, and so on.)

  We refer to $x times y$ as the _product_ of $x$ and $y$, and call $pi_1$ and $pi_2$ the _projection maps_. We denote the unique $h$ by $h = ang(f, g)$.
]

One thing to notice is that, this means that the set $cal(C) (a, x) times cal(C) (a, y) isomorphic cal(C) (a, x times y)$.

As a nontrivial example, we may see that the product of two elements in a preorder is their greatest lower bound.

Trivially, if a category has a terminal object and all (binary) products, then it will also have product of 3 objects (ternary products), 4 objects, and so on. We call such category a _cartesian category_.

#def-box[
  We say that a category is a _cartesian category_ if it has all finite products (including the empty product, which is the terminal object).
]

In Haskell, we may define a product as follows:

#code-box("02/03.hs")

with the built-in implementation as the _tuple_:

#code-box("02/04.hs")

=== Coproducts

The _dual_ (colimit variant) of product, called _coproduct_, generalizes the notion of a disjoint union of sets.

#def-box[
  Let $x$ and $y$ be objects in a category $cal(C)$. A _coproduct_ of $x$ and $y$ consists of three things:
  - an object, denoted $x + y$ and
  - two morphisms $i_1 colon x -> x + y$ and $i_2 colon y -> x + y$.
  These are with the universal property that for any other object $a$ with the same structure, there exists a unique morphism $h colon x + y -> a$.

  #cat-diagram(
    $
      x catedge("dr", "-|>", i_1)
      catedge("ddr", "-|>", f, bend: #(-30deg)) & &
      y catedge("dl", "-|>", i_2)
      catedge("ddl", "-|>", g, bend: #(30deg)) \
      & x + y catedge("d", "--|>", h) \
      & a
    $
  )

  We refer to $x + y$ as the _sum_ of $x$ and $y$, and call $i_1$ and $i_2$ the _inclusion maps_. We denote the unique $h$ by $h = [f, g]$.
]

Similar to a product, there is also an isomorphism of the two sets: $cal(C) (x, a) times cal(C) (y, a) isomorphic cal(C) (x + y, a)$.

#def-box[
  We say that a category is a _cocartesian category_ if it has all finite coproducts (including the empty coproduct, which is the initial) and we say that it is _bicartesian_ if it is both cartesian and cocartesian.
]

In Haskell, we can implement a general coproduct like this:

#code-box("02/06.hs")

However, Haskell already has this in the prelude, called #code("Either") with the following implementation:

#code-box("02/07.hs")

Since Haskell is a functional language, it has no states---no assigned value can be mutated. Thus, it "knows" how each data is initialized. We may retrieve the values used in the data construction by using pattern matching

#code-box("02/08.hs")

or using the #code("case") keyword

#code-box("02/09.hs")

== Exponentials

In $Set$ and in $Hask$, we have sets and types that describe the morphisms themselves (as we have seen with the type signature of the composition function #code("(.) :: (b -> c) -> (a -> b) -> (a -> c)")). We describe this notion with _exponential objects_.

#def-box[
  Let $A$ and $B$ be objects in a cartesian category $cal(C)$. An _exponential_ or _function object for morphisms $A$ to $B$_ is equipped with:
  - an object, $B^A$; and
  - a morphism $"eval"_(A, B) colon B^A times A -> B$.

  It should also have the universal property that for any object $X$ and morphism $e colon X times A -> B$, there exists a unique morphism $e' colon X -> B^A$ such that the following diagram commutes:

  #cat-diagram(
    $
      X times A catedge("r", "-|>", ang(e', id_A))
      catedge("dr", "-|>", e, bend: #(-30deg))
      & B^A times A catedge("d", "-|>", "eval"_(A, B)) \
      & B
    $
  )

  Essentially, $"eval"_(A, B)$ applies to $(f, a)$ by evaluating $f(a)$, and for existing $e$ that "takes in two arguments" from $X times A$, we have $e'$ that can take in $X$ and "hangs," turning the problem into a single argument evaluation. This process is what we call _currying_.
]

This definition gives the isomorphism $cal(C) (X times A, B) isomorphic cal(C) (X, B^A)$. Or, particularly, if we look to map a morphism $A -> B$ to a global element in $B^A$, we have $cal(C) (A, B) isomorphic cal(C) (1 times A, B) isomorphic cal(C) (1, B^A)$.

#def-box[
  We call a cartesian category with an exponential for every pair of objects a _cartesian closed category_.
]

The act of currying and uncurrying is already implemented in the Haskell prelude, but it can be implemented as follows:

#code-box("02/10.hs")

and

#code-box("02/11.hs")
