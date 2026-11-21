type env = {g: vec, wind: vec}
type projectile = {pos: point, velocity: vec}

fun tick ({g,wind} : env) ({pos, velocity} : projectile) : projectile =
    {pos=add(pos, velocity)
    ,velocity= add(add(velocity, g), wind)
    }

fun main () =
    let val eInit = {g = vec(0.0, ~0.007, 0.0),
                     wind = vec(~0.001, 0.0, 0.0)}
        val pInit = {pos = point(0.0, 1.0, 0.0),
                     velocity = normalize(vec(1.0, 1.0, 0.0))}
        val canvas = canvas(200,200)
        val white = color(1.0, 7.0, 1.0)
        fun ycoord {pos={y,...}, ...} = height canvas - (Real.round y)
        fun xcoord {pos={x,...}, ...} = Real.trunc x
        fun loop e p = let val p' = tick e p
                           val _ = writePixel(canvas
                                             , xcoord p'
                                             , ycoord p'
                                             , white)
                       in
                         if xcoord p' >= width canvas
                            orelse xcoord p' < 0
                            orelse ycoord p' >= height canvas
                         then writePPM (toPPM canvas)
                         else loop e p'
                       end
    in
      loop eInit pInit
    end
