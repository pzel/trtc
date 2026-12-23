fun main () =
    let val size = 100
        val xrange = iota size >| map (op- /> size div 2)
        val yrange = xrange
        val canvas = canvas(size,size)
        val depth = 7.77
        val distanceToEye = 0.1
        val red = color(1.0, 0.0, 0.0)
        val shift = translation(0.1, 0.3, 0.0)
        val f = Real.fromInt
        val s = sphere ()
        val eye = point(0.0, 0.0, ~(depth+distanceToEye))
        val _ = setTransform(s, scaling (depth, depth, depth))
        fun ycoord {y,...} = Real.round y
        fun xcoord {x,...} = Real.round x
        fun cast (w,h) =
          let val target = vec(f w, f h, depth)
              val r = ray(eye, target)
              val xs = intersect(s,r)
              val point = point(f \>(w+size)div 2, f \>(h+size)div 2, 0.0)
          in case hit xs
              of SOME _ => ignore \> writePixel(canvas, xcoord point, ycoord point, red)
               | NONE => ()
          end
        val _ = app (fn x => app (fn y => cast(x,y)) xrange) yrange
    in writePPM (toPPM canvas)
    end
