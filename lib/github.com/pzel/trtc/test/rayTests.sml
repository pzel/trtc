val _ = Assert.addTests "ray tests" [
    It "can be created and queried"
       (fn()=> let
          val origin = point(1.0, 2.0, 3.0)
          val direction = vec(4.0, 5.0, 6.0)
          val r = ray(origin, direction)
        in all[fn()=> #origin r =@= origin
              ,fn()=> #direction r =@= direction] end)
   ,It "can compute a point from a distance"
       (fn()=> let
          val r = ray(point(2.0, 3.0, 4.0),
                      vec(1.0, 0.0, 0.0))
        in all[fn()=> position(r, 0.0) =@= point(2.0, 3.0, 4.0)
              ,fn()=> position(r, 1.0) =@= point(3.0, 3.0, 4.0)
              ,fn()=> position(r, ~1.0) =@= point(1.0, 3.0, 4.0)
              ,fn()=> position(r, 2.5) =@= point(4.5, 3.0, 4.0)] end)

   ,It "intersects a sphere at two points"
       (fn()=> let
          val r = ray(point(0.0, 0.0, ~5.0), vec(0.0, 0.0, 1.0))
          val s = sphere()
          val xs = intersect(s, r)
        in all[fn()=> (length xs === 2) Int.toString
              ,fn()=> #t(hd xs) =~= 4.0
              ,fn()=> #t(hd (tl xs)) =~= 6.0] end)

   ,It "intersects a sphere at a tangent"
       (fn()=> let
          val r = ray(point(0.0, 1.0, ~5.0), vec(0.0, 0.0, 1.0))
          val s = sphere()
          val xs = intersect(s, r)
        in all[fn()=> (length xs === 2) Int.toString
              ,fn()=> #t(hd xs) =~= 5.0
              ,fn()=> #t(hd (tl xs)) =~= 5.0] end)

   ,It "misses a sphere"
       (fn()=> let
          val r = ray(point(0.0, 1.0, ~5.0), vec(0.0, 1.0, 0.0))
          val s = sphere()
          val xs = intersect(s, r)
        in (length xs === 0) Int.toString
        end)
   ,It "originates inside sphere"
       (fn()=> let
          val r = ray(point(0.0, 0.0, 0.0), vec(0.0, 0.0, 1.0))
          val s = sphere()
          val xs = intersect(s, r)
        in all[fn()=> (length xs === 2) Int.toString
              ,fn()=> #t(hd xs) =~= ~1.0
              ,fn()=> #t(hd (tl xs)) =~= 1.0] end)

   ,It "a sphere is behind the ray"
       (fn()=> let
          val r = ray(point(0.0, 0.0, 5.0), vec(0.0, 0.0, 1.0))
          val s = sphere()
          val xs = intersect(s, r)
        in all[fn()=> (length xs === 2) Int.toString
              ,fn()=> #t(hd xs) =~= ~6.0
              ,fn()=> #t(hd (tl xs)) =~= ~4.0] end)

   ,It "an intersection encapsulates t and object"
       (fn() => let
          val s = sphere ()
          val i = intersection (3.0, s)
        in all[fn()=> #object i == s
              ,fn()=> #t i =~= 3.0]
        end)

   ,It "sets the object on the intersection"
       (fn() => let
          val r = ray(point(0.0, 0.0, ~5.0), vec(0.0, 0.0, 1.0))
          val s = sphere ()
          val xs = intersect (s, r)
        in all[fn()=> (length xs === 2) Int.toString
              ,fn()=> #object (hd xs) == s
              ]
        end)

]

