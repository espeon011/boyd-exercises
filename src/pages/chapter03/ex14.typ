#import "../../lib.typ": alpha-enum, ex, proof

#let dom = math.op("dom")

== Exercise 3.14 (Convex-concave functions and saddle-points)

#ex[
  We say the function $f : RR^n times RR^m -> RR$ is _convex-concave_ if $f(x, z)$ is a concave function of $z$, for each fixed $x$, and a convex function of $x$, for each fixed $z$.
  We also require its domain to have the product form $dom f = A times B$, where $A subset.eq RR^n$ and $B subset.eq RR^m$ are convex.

  #alpha-enum[
    Give a second-order condition for a twice differentiable function $f : RR^n times RR^m -> RR$ to be convex-concave, in terms of its Hessian $nabla^2 f(x, z)$.
  ][
    Suppose that $f : RR^n times RR^m -> RR$ is convex-concave and differentiable, with $nabla f(tilde(x), tilde(z)) = 0$.
    Show that the _saddle-point property_ holds: for all $x, z$, we have
    $
      f(tilde(x), z) <= f(tilde(x), tilde(z)) <= f(x, tilde(z)).
    $
    Show that this implies that $f$ satisfies the _strong max-min property_:
    $
      sup_z inf_x f(x, z) = inf_x sup_z f(x, z)
    $
    (and their common value is $f(tilde(x), tilde(z))$).
  ][
    Now suppose that $f : RR^n times RR^m -> RR$ is differentiable, but not necessarily convex-concave, and the saddle-point property holds at $tilde(x), tilde(z)$:
    $
      f(tilde(x), z) <= f(tilde(x), tilde(z)) <= f(x, tilde(z))
    $
    for all $x, z$. Show that $nabla f(tilde(x), tilde(z)) = 0$.
  ]
]

#proof[
  #alpha-enum[
    $nabla^2 f(x, z)$ の左上 $n times n$ 小行列が半正定値かつ右下 $m times m$ 小行列が半負定値であることが必要十分条件である.
    実際, $z in B$ に対し $g_z (x) := f(x, z)$, $x in A$ に対し $h_x (z) := f(x, z)$ と定めると
    $
      nabla^2 f (x, z) = mat(nabla^2 g_z (x), *; *, nabla^2 h_x (z))
    $
    と書け, $f (x, z)$ が convex-concave であることは $nabla^2 g_z (x)$ が半正定値かつ $nabla^2 h_x (z)$ が半負定値であることと同値であるから上記のように書ける.
  ][
    $f(tilde(x), dot.c)$ は微分可能な凹関数であるから first-order condition より $tilde(z)$ は最大値を与える.
    よって任意の $z in B$ に対して $f(tilde(x), z) <= f(tilde(x), tilde(z))$ が成り立つ.
    $f(dot.c, tilde(z))$ に対しても同様に $f(tilde(x), tilde(z)) <= f(x, tilde(z))$ を得る.

    また, この結果を用いれば
    $
      f(tilde(x), tilde(z)) = inf_x f(x, tilde(z)) <= sup_z inf_x f(x, z) \
      f(tilde(x), tilde(z)) = sup_z f(tilde(x), z) >= inf_x sup_z f(x, z)
    $
    となり, 一般に $sup_z inf_x f(x, z) <= inf_x sup_z f(x, z)$ が成り立つことと合わせれば $sup_z inf_x f(x, z) = inf_x sup_z f(x, z) = f(tilde(x), tilde(z))$ を得る.
  ][
    $g(x) = f(x, tilde(z))$, $h(z) = f(tilde(x), z)$ と定めると $g$, $h$ は微分可能で $g(x)$ は $x = tilde(x)$ で最小値 $g(tilde(x)) = f(tilde(x), tilde(z))$ を取り,
    $h(z)$ は $z = tilde(z)$ で最大値 $h(tilde(z)) = f(tilde(x), tilde(z))$ を取る.
    従って $nabla g(tilde(x)) = bold(0)$ かつ $nabla h(tilde(z)) = bold(0)$ であり,
    よって
    $
      nabla f(tilde(x), tilde(z)) = vec(nabla g(tilde(x)), nabla h(tilde(z))) = bold(0)
    $
    を得る. $qed$
  ]
]
