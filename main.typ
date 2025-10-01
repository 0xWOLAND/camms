= Composable AMMs 

Let $cal(I) = {1, dots, n}$. Let $r in RR_(>0)^n$ be the reserve state, where $r_i$ is the reserve of asset $i$. 

Let a trade be the vector $Delta in RR^n$ that updates reserves $r -> r' = r+ Delta$.

== CFMM form
Let a CFMM be specified by the continuously differentiable funciton $F: RR_(>0)^n -> (0, infinity)$ 

Then the invariant is $F(r') = F(r)$ for all accepted trades $r' = r + Delta$. 

Assume that $F in C^1$ and log-concave

=== Pricing
For an infinitesimal pair trade $i -> j$ at state $r$, keeping $F$ constant we get 
$
  0 = d F(r) = sum_(k) partial_(r_k) F(r) d r_k) => (d r_j)/(d r_i) = (partial_(r_i) F(r))/(partial_(r_j) F(r))
$
So the spot price of $i$ in terms of $j$ (this should be standard) is 
$
  p_(i -> j) (r) = (partial_(r_i) F(r))/(partial_(r_j) F(r))
$

The output $y = T_(i -> j) (r;x)$ (the trade from $i$ to $j$ at state $r$ for input $x$) is the unique value that satisfies 
$
  F(r + x dot e_i - y dot e_j) = F(r)
$
(Invariant is preserved after adding asset $i$ and removing asset $j$)

And its derivative satisfies 
$
  d/(d x) T_(i -> j) (r;x) = (partial_(r_i) F(r'))/(partial_(r_j) F(r'))|_(r' = r + x dot e_i - T_(i -> j) (r;x) dot e_j)
$

== Composition Operators?
We can define composite CFMMs directly on the invariants $F$ under the same-assets and shared-asset settings. 
=== Parallel composition

Suppose that we have two CFMMs on teh same $n$ assets with invariants $F_1, F_2: RR_(>0)^n -> (0, infinity)$. Then let the merged CFMM have the invariant 
$
  P_parallel (r) = sup_(r_1 + r_2 = r) F_1(r_1) F_2(r_2)
$

So the pool allocates teh total reserves $r$ into two sub-pools with reserves $r_1, r_2$ and the invariant is the product of the two invariants. 

If $log F_1$ and $log F_2$ are concave, then $log P_parallel$ is also concave because it is the sup of concave functions. 

Let $(r_1^*, r_2^*)$ be the optimal allocation for a given $r$. Then we have the Lagrangian

$
  cal(L)(r_1, r_2, lambda) = log F_1(r_1) + log F_2(r_2) + lambda^top (r - r_1 - r_2)
$

Setting gradients to zero we get 
$
  gradient log F_1 (r_1^*) = lambda \
  gradient log F_2 (r_2^*) = lambda \
$

Since both gradients are $lambda$ and $gradient log F$ represents teh marginal price vector, at optimal split both sub-pools must offer the same prices for all trading pairs. 

$
  gradient log P_parallel (r) = gradient log F_1 (r_1^*) = gradient log F_2 (r_2^*)
$

Also, clearly $P_parallel (r) >= max (F_1(r), F_2(r))$ and it is commutative/associative. 

=== fiber product

Let asset index set split as disjoint bocks $X,Y, Z$ with dims $n_X, n_Y, n_Z >= 1$
- $A$ trades $X <-> Y$ with invariant $F_A$
- $B$ trades $Y <-> Z$ with invariant $F_B$

Let the fiber CFMM on $X <-> Z$ by 
$
  P_"fib" (x, z) = sup_(s in RR^(n_Y)_(>0)) F_(A) (x,s) F_B (s, z)
$

If $log F_A$ and $log F_B$ are concave, 
$
  log P_"fib" (x, z) = sup_s (log F_A (x, s) + log F_B (s, z))
$

is concave in (x, z) so $P_"fib"$ is concave. 

Also, if $s^* (x, z)$ is the supremum then 
$
  gradient_s log F_A (x, s^*) + gradient_z log F_B (s^*, z) = 0
$

so the marginal prices of the shared asset block $Y$ matches across the two legs 