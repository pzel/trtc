fun main () =
    let val p = point(0.0, 1.0, 0.0)
        val canvas = canvas(600,600)
        val white = color(1.0, 1.0, 1.0)
        fun ycoord {y,...} = height canvas - (Real.round y)
        fun xcoord {x,...} = Real.trunc x
        val nextHour = rotationZ(Math.pi/6.0)
        val shift = translation(300.0, 300.0, 0.0)
        val scale = scaling(70.0, 70.0, 0.0)
        val _ = foldl
                  (fn(h, t) => let val newT = nextHour |*| t
                                   val p' = shift |*| scale |*| newT |* p
                                   val _ = writePixel( canvas
                                                     , xcoord p'
                                                     , ycoord p'
                                                     , white)
                               in newT end)
                  idMatrix
                  (List.tabulate(12, id))
    in writePPM (toPPM canvas)
    end
