type env = {g: vec, wind: vec}
type projectile = {pos: point, velocity: vec}


fun tick ({g,wind} : env) ({pos, velocity} : projectile) : projectile =
    {pos=add(pos, velocity)
    ,velocity= add(add(velocity, g), wind)
    }


fun main () =
    let val eInit = {g = vec(0.0, ~0.1, 0.0),
                     wind = vec(~0.01, 0.0, 0.0)}
        val pInit = {pos = point(0.0, 1.0, 0.0),
                     velocity = normalize(vec(1.0, 1.0, 0.0))}
        fun loop e p = let val p' = tick e p
                           val _ = (PolyML.print(p') ; print"\n")
                       in
                         if Real.<=(#y (#pos p'), 0.0)
                         then ()
                         else loop e p'
                       end
        val _ = PolyML.print_depth 100
    in
      loop eInit pInit
    end
