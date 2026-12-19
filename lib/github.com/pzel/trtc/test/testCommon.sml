infix 1 =~= =@= =*= =||= =//=
fun op =~= (a: real, b: real) = Assert.equal Real.== Real.toString (a, b)
fun op =@= (t: tuple, u: tuple) = Assert.equal tupleEq tupleToString (t,u)
fun op =*= (c: color, d: color) = Assert.equal colorEq PolyML.makestring (c,d)
fun op =||= (m: matrix, n: matrix) = Assert.equal matrixEq PolyML.makestring (m,n)
fun op =//= (m: matrix, n: matrix) = Assert.unequal matrixEq PolyML.makestring (m,n)

(* let's try a less noisy approach *)

fun op isIntersection (a,b) = Assert.equal intersectionEq intersectionToString (a,b)
infix 1 isIntersection

fun op isTuple (a,b) = Assert.equal tupleEq tupleToString (a,b)
infix 1 isTuple

val S = It
