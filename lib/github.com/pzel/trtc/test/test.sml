infix 1 =~= =@=
fun op =~= (a: real, b: real) : assertion =
    if Real.==(a,b) then Assert.succeed \> Real.toString a
    else Assert.fail' (Real.toString a) (Real.toString b)

fun op =@= (t: tuple, u: tuple) : assertion =
    if tupleEq(t,u) then Assert.succeed \> tupleToString t
    else Assert.fail' (tupleToString t) (tupleToString u)

val tuplesTests = [
  T(fn()=> #x (tuple(4.3, ~4.2, 3.1, 1.0)) =~= 4.3)
 ,T(fn()=> #y (tuple(4.3, ~4.2, 3.1, 1.0)) =~= ~4.2)
 ,T(fn()=> #z (tuple(4.3, ~4.2, 3.1, 1.0)) =~= 3.1)
 ,T(fn()=> #w (tuple(4.3, ~4.2, 3.1, 1.0)) =~= 1.0)
 ,T(fn()=> isPoint(tuple(4.3, ~4.2, 3.1, 1.0)) == true)
 ,T(fn()=> isVector(tuple(4.3, ~4.2, 3.1, 1.0)) == false)
 ,T(fn()=> isPoint(tuple(4.3, ~4.2, 3.1, 0.0)) == false)
 ,T(fn()=> isVector(tuple(4.3, ~4.2, 3.1, 0.0)) == true)
 ,T(fn()=> point(1.1, ~2.2, 3.3) =@= tuple(1.1, ~2.2, 3.3, 1.0))
 ,T(fn()=> vec(4.0, ~3.0, 2.0) =@= tuple(4.0, ~3.0, 2.0, 0.0))

 ,It"adds two tuples"(
    fn()=> add(tuple(3.0, ~1.0, 5.0, 1.0),
               tuple(3.0, 1.0, ~2.0, 0.0))
           =@= tuple(6.0, 0.0, 3.0, 1.0))
 ,It"subtracting a point from a point gives a vector"(
    fn()=> sub(point(3.0, 2.0, 1.0),
               point(5.0, 6.0, 7.0))
           =@= vec(~2.0, ~4.0, ~6.0))
 ,It"subtracting a vector from a point gives a point"(
    fn()=> sub(point(3.0, 2.0, 1.0),
               vec(5.0, 6.0, 7.0))
           =@= point(~2.0, ~4.0, ~6.0))
 ,It"subtracting two vectors"(
    fn()=> sub(vec(3.0, 2.0, 1.0),
               vec(5.0, 6.0, 7.0))
           =@= vec(~2.0, ~4.0, ~6.0))
 ,It"negate tuple"(
    fn()=> neg(tuple( 3.0,  2.0,  1.0,  4.0))
           =@= tuple(~3.0, ~2.0, ~1.0, ~4.0))
 ,It"scalar multiplication"(
    fn()=> scale(tuple( 3.0,  2.0,  ~1.0,  4.0), 3.0)
                =@= tuple(9.0, 6.0, ~3.0, 12.0))
 ,It"scalar division"(
    fn()=> divide(tuple( 3.0,  2.0,  ~1.0,  4.0), 3.0)
               =@= tuple(1.0, 2.0/3.0, ~1.0/3.0, 4.0/3.0))

 ,It"magnitude"(
    fn()=> mag(vec(1.0, 2.0, 3.0))
           =~= Math.sqrt 14.0)

 ,It"magnitude 2"(
    fn()=> mag(vec(0.0, 0.0, 1.0))
           =~= 1.0)
 ,It"normalizing vector 1"(
    fn()=> normalize(vec(0.0, 0.0, 4.0))
           =@= vec(0.0, 0.0, 1.0))

 ,It"normalizing vector 2"(
    fn()=> normalize(vec(1.0, 2.0, 3.0))
           =@= vec(1.0/Math.sqrt(14.0),
                   2.0/Math.sqrt(14.0),
                   3.0/Math.sqrt(14.0)))

 ,It"does dot product"(
    fn()=> let val v1 = vec(1.0, 2.0, 3.0)
               val v2 = vec(2.0, 3.0, 4.0)
           in dot(v1, v2) =~= 20.0 end)
 ,It"does cross product"(
    fn()=> let val a = vec(1.0, 2.0, 3.0)
               val b = vec(2.0, 3.0, 4.0)
               val xab = xprod(a,b)
           in xab =@= vec(~1.0, 2.0, ~1.0)
           end)

 ,It"does cross product 2"(
    fn()=> let val a = vec(1.0, 2.0, 3.0)
               val b = vec(2.0, 3.0, 4.0)
               val xba = xprod(b,a)
           in xba =@= vec(1.0, ~2.0, 1.0)
           end)
]

fun main () =
	runTestsWith tuplesTests (CommandLine.arguments())
