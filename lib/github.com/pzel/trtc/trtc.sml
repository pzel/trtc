type tuple = {x:real, y: real, z: real, w: real}

fun tuple(x,y,z,w) = {x=x,y=y,z=z,w=w}
fun point(x,y,z)   = {x=x,y=y,z=z,w=1.0}
fun vec(x,y,z)     = {x=x,y=y,z=z,w=0.0}

fun add ({x=x1,y=y1,z=z1,w=w1}: tuple,
         {x=x2,y=y2,z=z2,w=w2}: tuple) : tuple =
    tuple(x1+x2, y1+y2, z1+z2, w1+w2)

fun sub ({x=x1,y=y1,z=z1,w=w1}: tuple,
         {x=x2,y=y2,z=z2,w=w2}: tuple) : tuple =
    tuple(x1-x2, y1-y2, z1-z2, w1-w2)

fun neg ({x,y,z,w}: tuple) : tuple =
    tuple(~x, ~y, ~z, ~w)

fun scale ({x,y,z,w}: tuple, r: real) : tuple =
    tuple(x*r, y*r, z*r, w*r)

fun divide ({x,y,z,w}: tuple, r: real) : tuple =
    tuple(x/r, y/r, z/r, w/r)

fun divide ({x,y,z,w}: tuple, r: real) : tuple =
    let val v = 1.0/r in tuple(x*v, y*v, z*v, w*v) end

fun mag ({x,y,z,w}: tuple) : real =
    let val sq = Math.pow /> 2.0
    in Math.sqrt(sq x + sq y + sq z + sq w) end

fun norm (t as {x,y,z,w}: tuple) : tuple =
    let val m = 1.0 / mag t
    in tuple(x * m, y * m, z * m, w * m) end

fun dot ({x=x1,y=y1,z=z1,w=w1}: tuple,
         {x=x2,y=y2,z=z2,w=w2}: tuple) : real =
    x1 * x2 + y1 * y2 + z1 * z2 + w1 * w2

fun tupleEq (t: tuple, u: tuple) : bool =
    Real.==(#x t,# x u) andalso
    Real.==(#y t,# y u) andalso
    Real.==(#z t,# z u) andalso
    Real.==(#w t,# w u)

fun tupleToString ({x,y,z,w}: tuple) =
    let val r = Real.toString
    in "("^r x^", "^r y^", "^r z^", "^r w^")"
    end

fun isVector ({w, ...}:tuple) = Real.==(w,0.0)
fun isPoint ({w, ...}:tuple) = Real.==(w,1.0)
