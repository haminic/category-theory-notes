#import "../preamble.typ": *

= Categories, Types, and Functions

== Sets and functions

=== Sets

#def-box[
  A _set_ is a collection of objects. For example, $X = {0, 1, 2}$ is a set containing _elements_ $0$, $1$, and $2$. We say that those elements are _in_ the set, denoted as $0, 1, 2 in X$.

  For a set $S$, we denote its _cardinality_ by $|S|$, which is the number of elements in the set. For example, $|X| = 3$.

  We say that a set $A$ is a _subset_ of set $B$ if every elements of $A$ is also in $B$, written as $A subset.eq B$.
]

Notation of common sets:
- $NN := {0, 1, 2, ...}$ -- the natural numbers
- $underline(n) := {1, 2, ..., n}$ -- the $n$-th ordinal
- $emptyset := {}$ -- the empty set
- $ZZ := {..., -2, -1, 0, 1, 2, ...}$ -- the integers
- $BB := {#`true`, #`false`}$ -- the booleans

#def-box[
  A _cartesian product_ of two sets, $A$ and $B$, denoted as $A times B$ is the set of all pairs $(a, b)$ where $a in A$ and $b in B$.
]

=== Functions

#def-box[
  Let $X$ and $Y$ be sets. A _function $f$ from $X$ to $Y$_, denoted as $f colon X -> Y$, is a subset of $X times Y$ such that any $x in X$ there is one, and only one, $y in Y$ such that $(x, y) in f$. We denote such corresponding $y$ as $f(x)$ or $f space x$.

  We call $X$ the _domain_, and $Y$ the _codomain_.
]

An important function is the identity function $id_X colon X -> X$ which maps $x mapsto x$.

#def-box[
  Let $f colon X -> Y$ and $g colon Y -> Z$ be functions. Their _composite_, written as $g compose f$, is the function from $X$ to $Z$ which maps $x mapsto Z$.
]

#def-box[
  An _isomorphism from $X$ to $Y$_, is a function $f colon X -> Y$ such that there exists a function $g colon Y -> X$ where $g compose f = id_X$ and $f compose g = id_Y$.
]


== Categories

=== Definition of a category

#def-box[
  A _category_ $cal(C)$ consists of four constituents:
  - a set of objects $Ob(cal(C))$, elements of which are called _objects_;
  - for any two objects $c, d in Ob(cal(C))$, there is a set $cal(C) (c, d)$ (or $#math.op([Hom])_cal(C) (c, d)$) called a _homset_, elements of which are called _morphisms from $c$ to $d$_ (we write $f in cal(C) (c, d)$ as $f colon c -> d$);
  - for each object $c$, there is a chosen element $id_c in cal(C) (c, c)$ (or $id_c colon c -> c$); and
  - for any three objects, $c$, $d$, and $e$, and morphisms $f colon c -> d$ and $g colon d -> e$, there is a chosen morphism $g compose f colon c -> e$.

  These constituents are subject to these constraints:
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
]

=== Simple examples

#ex-box[
  The _category of sets and functions_, $Set$, is a category with
  - $Ob(Set)$ is the set of all sets (in a universe $cal(U)$),
  - $Set(X, Y)$ is the set of all functions from $X$ to $Y$,
  - identity morphisms are the identity functions, and
  - composition of two morphisms is the composition of the two functions.
]

One can verify that $Set$ also satisfies the unital and associative law.

#ex-box[
  There is a category $One$ with one object, which we call $1$, and a single morphism $id_1$.
  #cat-diagram(
    $
      1 catsedge("-|>", id_1)
    $
  )
]

#ex-box[
  #let Disc = $op(bold("Disc"))$
  There is a _discrete category_ of $n$ discrete objects $Disc(n)$ with a single identity morphism for each of the objects.
  #cat-diagram(
    $
      1 catsedge("-|>", id_1) &
      2 catsedge("-|>", id_2) &
      ... &
      n catsedge("-|>", id_n) &
    $
  )
]

#ex-box[
  Apart from $One$, we define _ordinal categories_ like this:
  - $Zero$ is the empty category
  - $bold("2")$ like this:
    #cat-diagram(
      $
        1 catedge("r", "-|>", f_12) & 2
      $
    )
  - $bold("3")$ like this:
    #cat-diagram(
      $
        1 catedge("r", "-|>", f_12) &
        2 catedge("r", "-|>", f_23) &
        3
      $
    )
  - and so on.

  (Note that we will omit compositions and identities.)
]

#ex-box[
  The isomorphism category we call $bold("I")$:
  #cat-diagram(
    $
      1 catedge("r", "-|>", f, bend: #20deg) & 2 catedge("l", "-|>", g, bend: #20deg)
    $
  )
  Implicitly, this has the property that $f compose g = id_1$ and $g compose f = id_2$.
]

Seeing that categories can be represented via graphs. We may define a construction of a category from any given graph.

#ex-box[
  The _free category_ of a (not necessarily simple) directed graph $G$, $Free(G)$, is a category whose objects are the vertices, and homsets $(Free(G)) space (u, v)$ are the paths from $u$ to $v$.
]

=== Special categories

#def-box[
  A _monoid_ $(M, e, diamond.small)$ consists of
  - a set $M$ called the _carrier_;
  - a binary operation $diamond.small colon M times M -> M$, which is associative, called the _operation_; and
  - an element $e in M$, which is the identity of $diamond.small$ in $M$, called the _unit_.

  This is essentially a roundabout way to classify a category with exactly one object.
]

#def-box[
  A _preorder_ $(P, <=)$ consists of
  - a set $P$, and
  - a reflexive and transitive relation $<=$ on $P$ called the _order_.

  This is a category with exactly $0$ or $1$ element in any homset.
]

=== Operations on categories

#ex-box[
  For any category $cal(C)$, we can build the _opposite category_ $cal(C)^"op"$ by "reversing the arrows." Essentially,
  $
    cal(C)^op (a, b) = cal(C) (b, a)
  $
]

#ex-box[
  For any categories $cal(C)$ and $cal(D)$, we can build the _product category_ $cal(C) times cal(D)$ with objects as $Ob(cal(C)) times Ob(cal(D))$ and morphisms as a pair of two morphisms from $cal(C)$ and $cal(D)$ with respected transitions.
]

=== Thinking in a category

Akin to how we can determine elements of a set $S$ by looking at all functions (or, morphisms in the $Set$ category) from $underline(1)$ to $S$, we can generalize this notion to other categories:

#def-box[
  Let $c$ be an object in a category $cal(C)$. Given an object $a$, a _generalized element of $a$ of shape $c$_ is a morphism $e colon c -> a$.

  Think of this as the "elements in $a$" from the perspective of $c$.
]

Next, we look at the notion of _equivalency_ in a category.

#def-box[
  Let $a$ and $b$ be objects in a category $cal(C)$. We say that a morphism $f colon a -> b$ is an _isomorphism_ if there is a morphism $g colon b -> a$ such that $g compose f = id_a$ and $f compose g = id_b$. We call $g$ the _inverse_ of $f$, written as $f^(-1)$.

  We will also say that if such $f$ exists, then $a$ and $b$ are _isomorphic_.
]

This notion is useful because it means that $a$ and $b$ "looks the same" from the perspective of any other object. That is, given another object $c$, there exists a bijection from $cal(C) (c, a)$ to $cal(C) (c, b)$. That bijective function is simply $f compose blank$ (a function that maps a function $h mapsto f compose h$) with inverse $f^(-1) compose blank$.

== Categories and Haskell

=== Lambda calculus

Haskell's syntax is based on _lambda calculus_. It is a compact language for describing functions using lambda abstraction and function application.

Beginning with symbols like $x$, $y$, $z$, we can construct sentences in lambda calculus, called _lambda terms_. Lambda terms may be composed as follows:
+ Given a lambda term $A$ and a variable $x$, lambda abstraction creates a new lambda term $lambda x . A$, which describes a function that takes an input and returns $A$ replacing $x$ with that input.
+ Given a lambda term $A$ and $B$, function application $A B$ _evaluates_ term $A$. For example $(lambda x . x y) (z) = z y$.

We will consider two lambda terms the same if we can do function applications to get the same results on both terms.

A lambda term in Haskell is written with this notation: #code("square = \\x -> x ^ 2") means $#code("square") = lambda x . x^2$. Think of the #code("\\") as a sort of half a lambda character.

To write more concisely, we may also use Haskell's pattern matching to define functions, as follows.

#code-box("01/01.hs")

=== Haskell types and its category

Debugging programs in pure lambda calculus is not really viable for humans. To solve this, functional programming languages like Haskell employ a type system. We may use #code(":t <expr>") or #code(":type <expr>") to check the type of an expression.

To explicitly declare that term #code("x") has type #code("A"), we write #code("x :: A"). But note that it's note necessary to declare type all the time, as Haskell has a type inference system that can infer the types of any terms with minimal information.

Functions from #code("a") to #code("b") in Haskell have the type #code("a -> b"). We may compose functions by using the #code(".") operator:

#code-box("01/02.hs")

Note that this is just a syntactic sugar for a function named #code("(.)") that has the type #code("(.) :: (b -> c) -> (a -> b) -> (a -> c)"). That is,

#code-box("01/03.hs")

This also works with any binary operator like #code("+") or #code("-"), or you can even define your own binary operator. For example, we can define the compose operator ourselves:

#code-box("01/04.hs")

So why is Haskell and functional programming related to category theory? Because the type system along with functions form a category called $Hask$.
