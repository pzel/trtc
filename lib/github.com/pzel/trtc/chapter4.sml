fun main () =
    let val canvas = canvas(600,600)
        val depth = 100.0
        val red = color(1.0, 0.0, 0.0)
        val eye = point(0.0, 0.0, ~depth)
        val shift = translation(10.0, 10.0, 0.0)
        val f = Real.fromInt
        val s = sphere ()
        val _ = setTransform(s, scaling(10.0, 10.0, 10.0))
        fun ycoord {y,...} = height canvas - (Real.round y)
        fun xcoord {x,...} = Real.trunc x
        fun cast (w,h) =
          let val target = vec(f w, f h, depth)
              val r = ray(eye, target)
              val xs = intersect(s,r)
              val pixel = shift |* point(f w, f h, 0.0)
(*               val _ = print(PolyML.makestring pixel ^ "\n")*)
          in case hit(xs) of
                 SOME _ => ignore \> writePixel(canvas, xcoord pixel, ycoord pixel, red)
               | NONE => ()
          end
        val _ = app (fn x => app (fn y => cast(x,y)) (iota 600)) (iota 600)
    in writePPM (toPPM canvas)
    end
