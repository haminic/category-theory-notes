#import "@preview/touying:0.7.1": *
#import themes.simple: *
#import "preamble.typ": *

#show: simple-theme.with(
  aspect-ratio: "16-9",
  footer: [Category Theory and Algebra of Types],
)

#show: doc => {
  import "prehamble/layout.typ": *
  import "prehamble/fix-lists.typ": *
  set text(font: ("STIX Two Text", "Noto Serif Thai"), stretch: 90%)
  set par(justify: true)
  show heading: set par(justify: false)
  show math.equation: set text(font: "STIX Two Math")
  show raw: set text(font: "Maple Monomon NF")
  show: head-foot
  show: fix-lists
  doc
}

#set text(size: 20pt)

#title-slide[
  = Category Theory
  == and the Algebra of Types
  #v(2em)

  Kittichet Arayasujin

  April 24, 2026
]


= What is a Category?


== Definition of a category

#def-box[
  A _category_ $cal(C)$ consists of four things:
  + a set of objects $Ob(cal(C))$, elements of which are called _objects_;
  + for any two objects $c, d in Ob(cal(C))$, there is a set $cal(C) (c, d)$ called a _homset_, elements of which are called _morphisms from $c$ to $d$_ ($f colon c -> d$);
  + for each object $c$, there is a chosen morphism $id_c colon c -> c$; and
  + for any three objects, $c$, $d$, and $e$, and morphisms $f colon c -> d$ and $g colon d -> e$, there is a chosen morphism $g compose f colon c -> e$.

  #block(breakable: false, width: 100%, [
    These are subject to two constraints:
    - (unital law) for any morphism $f colon c -> d$,
      $
        f compose id_c = id_d compose f = f,
      $
    - (associative law) for any three morphisms
      $
        c_1 -->^(f_1) c_2 -->^(f_2) c_3 -->^(f_3) c_4,
      $
      we have
      $
        (f_3 compose f_2) compose f_1 = f_3 compose (f_2 compose f_1) = f_3 compose f_2 compose f_1.
      $

  ])
]


== Examples

- Category of sets #footnote["small" sets] and (mathematical) functions: $bold("Set")$
- Category of types and functions: $bold("Hask")$
- Interestingly, category of categories #footnote["small" categories] and their mappings #footnote[which are called _functors_] form a category: $bold("Cat")$

#align(center, cat-diagram($
  a catedge("ud", "-|>", id_a, bend: #(130deg)) catedge("r", "-|>", f) catedge("dr", "-|>", g compose f, bend: #(-20deg)) & b catedge("d", "-|>", g) catedge("ud", "-|>", id_b, bend: #(130deg)) \
  & c catedge("ud", "-|>", id_c, bend: #(-130deg))
$))


= Thinking inside a Category

Thinking categorically means we only look at the _relations_ between objects. \
We never ask what's inside an object, we ask what's its relation with others.


== Isomorphisms: the notion of equality

#def-box[
  Let $a$ and $b$ be objects in a category $cal(C)$. We say that a morphism $f colon a -> b$ is an _isomorphism_ if there is a morphism $g colon b -> a$ such that $g compose f = id_a$ and $f compose g = id_b$. We call $g$ the _inverse_ of $f$, written as $f^(-1)$.

  We will also say that if such $f$ exists, then $a$ and $b$ are _isomorphic_.
]

This notion is useful because it means that $a$ and $b$ "looks the same" from the perspective of any other object. That is, given another object $c$, there exists a bijection from $cal(C) (c, a)$ to $cal(C) (c, b)$.


== Generalized elements

- In set theory, if we want to know an element in a set, we explicitly look at what's inside a set.
- We may generalize this notion by noticing that an element in a set $S$ correspond to a function $f colon 1 -> S$.

#align(center, image("slide-assets/IMG_3354.png", width: 30%))


#pagebreak()
- This notion can easily be generalized categorically, as follows.

#def-box[
  Let $c$ be an object in a category $cal(C)$. Given an object $a$, a _generalized element of $a$ of shape $c$_ is a morphism $e colon c -> a$.

  Think of this as the "elements in $a$" from the perspective of $c$.
]

- What kind of object(s) should define the shape of the "canonical" elements of objects?


= Universal Constructions

A universal construction defines an object by its relationship to all other objects, specifying it as the "best" way to satisfy a certain pattern of morphisms.

Universal constructions will always be unique up to an isomorphism.


== Terminal objects

#def-box[
  Let $cal(C)$ be a category. An object $1$ in $cal(C)$ is called a _terminal object_ if for every object $a$, there is a unique morhism $!_a colon a -> 1$.
]

- In $Set$, any singleton set is a terminal object---there is one and only one function (morphism) from any set (object) to it.

- In $Hask$, we call this the _unit type_. In Haskell, it is the type #code("()"), but we may define our own with the following constructor:

  #code-box("slides/01.hs")

- This is actually how we can define _global elements_, the "canonical" element, as generalized elements of shape $1$.


== Initial objects

#def-box[
  Let $cal(C)$ be a category. An object $0$ in $cal(C)$ is called an _initial object_ if for every object $a$, there is a unique morhism $!_a colon 0 -> a$.
]

- In $Set$, the empty set ($emptyset$) is an initial object---there is only one function (the empty function) from the empty set to any other set.

- In $Hask$, we call this the _void type_. It is the type #code("Void") defined in the Haskell prelude, but we can define it like this (a type with no terms):

  #code-box("slides/02.hs")

- Terminals and initials are what we call _duals_. They are sort of "opposites." Formally, an initial object of $cal(C)$ is a terminal object of $cal(C)^"op"$, the opposite category.


== Products

#{
  set text(size: 18.5pt)
  def-box[
    Let $x$ and $y$ be objects in a category $cal(C)$. A _product_ of $x$ and $y$ consists of three things:
    - an object, denoted $x times y$ (the product object of $x$ and $y$) and
    - two morphisms $pi_1 colon x times y -> x$ and $pi_2 colon x times y -> y$.
    These should also have the universal property that for any other object, say $a$, with morphisms $f colon a -> x$ and $g colon a -> y$, there exists a unique morphism $ang(f, g) colon a -> x times y$ such that the following diagram commutes:

    #cat-diagram(
      $
        & a catedge("ddl", "-|>", f, bend: #(-40deg))
        catedge("ddr", "-|>", g, bend: #(40deg))
        catedge("d", "--|>", ang(f, g)) \
        & x times y catedge("dl", "-|>", pi_1)
        catedge("dr", "-|>", pi_2) \
        x & & y
      $
    )
  ]
}


#pagebreak()

- In $Set$, given sets $A$ and $B$, their product is the cartesian product $A times B$.

- In $Hask$, given types $a$ and $b$, their product is a _product type_, it is written as #code("(a, b)") in Haskell. We can define our own product like this:

  #code-box("slides/03.hs")

- The terminal object $1$ acts as a product identity or an empty product:
  $
    a isomorphic a times 1 isomorphic 1 times a
  $


== Coproducts

#{
  set text(size: 18.5pt)
  def-box[
    Let $x$ and $y$ be objects in a category $cal(C)$. A _coproduct_ of $x$ and $y$ consists of three things:
    - an object, denoted $x + y$ (the coproduct object of $x$ and $y$) and
    - two morphisms $i_1 colon x -> x + y$ and $i_2 colon y -> x + y$.
    These should also have the universal property that for any other object, say $a$, with morphisms $f colon x -> a$ and $g colon y -> a$, there exists a unique morphism $[f, g] colon x + y -> a$ such that the following diagram commutes:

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
  ]
}


#pagebreak()

- This is the dual of products.

- In $Set$, given sets $A$ and $B$, their coproduct is the disjoint union $A union.dot B$ or $A union.sq B$.

- In $Hask$, given types $a$ and $b$, their coproduct is a _sum type_, it is defined as #code("Either a b") in the Haskell prelude. However, we may define our own coproduct like this:

  #code-box("slides/04.hs")

- Since coproducts are duals of products, we can reverse the arrows to see that the initial object $0$ acts as a coproduct identity:
  $
    a isomorphic a + 0 isomorphic 0 + a
  $


== Exponentials


#[
  #set text(size: 18.5pt)
  In $Set$, we have these sets that represent the functions themselves. Exponentials generalize this idea of objects that represent morphisms.
  #def-box[
    Let $a$ and $b$ be objects in a cartesian category $cal(C)$. An _exponential_ or _function object for morphisms $a$ to $b$_ is equipped with:
    - an object, $b^a$; and
    - a morphism $"eval"_(a, b) colon b^a times a -> b$.

    It should also have the universal property that for any object $x$ and morphism $e colon x times a -> b$, there exists a unique morphism $e' colon x -> b^a$ such that the following diagram commutes:

    #cat-diagram(
      $
        x times a catedge("r", "-|>", ang(e', id_a))
        catedge("dr", "-|>", e, bend: #(-30deg))
        & b^a times a catedge("d", "-|>", "eval"_(a, b)) \
        & b
      $
    )

  ]

]


#pagebreak()

- To put into perspective: in $Set$, if we have sets $A$ and $B$, $"eval"_(A, B)$ applies to $(f, a) in B^A times A$ by evaluating $f(a)$, and for existing $e$ that "takes in two arguments" from $X times A$, we have $e'$ that can take in $X$ and "hangs," turning the problem into a single argument evaluation. This process is what we call _currying_ in functional programming.

- This currying property can be written as
  $
    b^(x times a) isomorphic (b^a)^x
  $

- Like stated earlier, this object corresponds to morphisms. This means that the "elements" in $b^a$ must be isomorphic to the morphisms $a -> b$. Formally,
  $
    cal(C) (a, b) isomorphic cal(C) (1, b^a).
  $

- In $Hask$, function types are the exponentials. We write this as #code("a -> b") in Haskell.


= The Algebra of Types

== The algebra of types

The mappings between categorical constructions and types reveal a perfect correspondence with high school algebra:

#align(center, table(
  columns: (auto, auto, auto),
  inset: 10pt,
  align: horizon,
  table.header([*Construction*], [*Type*], [*Algebraic Analog*]),
  [Initial Object], [#code("Void")], [$0$],
  [Terminal Object], [#code("()")], [$1$],
  [Coproduct], [#code("Either a b")], [$a + b$],
  [Product], [#code("(a, b)")], [$a times b$],
  [Exponential], [#code("a -> b")], [$b^a$],
))

== Algebraic identities

Interestingly, a lot of algebraic identities hold #footnote[for bicartesian closed categories] just like it would in high school algebra. For example:

- $a times (b + c) = a times b + a times c$

- $a^(b + c) = a^b times a^c$

- If we define $2 = 1 + 1$, $3 = 2 + 1$, and so on, we have
  $
    a^n = a times a times ... times a.
  $

- Even some wild properties may hold, as will be shown later.


== Cool example

Given a #code("List") defined as

#code-box("slides/05.hs")

we can write this algebraically as

$
  "List"(A) = 1 + A times "List"(A).
$

Then, treating this like algebra:
$
  (1 - A) "List"(A) &= 1 \
  "List"(A) &= 1 / (1 - A) \
  "List"(A) &= 1 + A + A^2 + A^3 + ...
$
