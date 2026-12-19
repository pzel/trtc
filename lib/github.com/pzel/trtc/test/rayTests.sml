val _ = Assert.addTests "ray tests" [
    S"a ray can be created and queried"
       (fn()=> let
          val origin = point(1.0, 2.0, 3.0)
          val direction = vec(4.0, 5.0, 6.0)
          val r = ray(origin, direction)
        in all[fn()=> #origin r isTuple origin
              ,fn()=> #direction r isTuple direction] end)
   ,S"a ray can compute a point from a distance"
       (fn()=> let
          val r = ray(point(2.0, 3.0, 4.0),
                      vec(1.0, 0.0, 0.0))
        in all[fn()=> position(r, 0.0) isTuple point(2.0, 3.0, 4.0)
              ,fn()=> position(r, 1.0) isTuple point(3.0, 3.0, 4.0)
              ,fn()=> position(r, ~1.0) isTuple point(1.0, 3.0, 4.0)
              ,fn()=> position(r, 2.5) isTuple point(4.5, 3.0, 4.0)] end)

   ,S"intersection of a sphere at two points"
       (fn()=> let
          val r = ray(point(0.0, 0.0, ~5.0), vec(0.0, 0.0, 1.0))
          val s = sphere()
          val xs = intersect(s, r)
        in all[fn()=> (length xs === 2) Int.toString
              ,fn()=> #t(hd xs) =~= 4.0
              ,fn()=> #t(hd (tl xs)) =~= 6.0] end)

   ,S"intersection of a sphere at a tangent"
       (fn()=> let
          val r = ray(point(0.0, 1.0, ~5.0), vec(0.0, 0.0, 1.0))
          val s = sphere()
          val xs = intersect(s, r)
        in all[fn()=> (length xs === 2) Int.toString
              ,fn()=> #t(hd xs) =~= 5.0
              ,fn()=> #t(hd (tl xs)) =~= 5.0] end)

   ,S"intersect misses a sphere"
       (fn()=> let
          val r = ray(point(0.0, 1.0, ~5.0), vec(0.0, 1.0, 0.0))
          val s = sphere()
          val xs = intersect(s, r)
        in (length xs === 0) Int.toString
        end)
   ,S"originates inside sphere"
       (fn()=> let
          val r = ray(point(0.0, 0.0, 0.0), vec(0.0, 0.0, 1.0))
          val s = sphere()
          val xs = intersect(s, r)
        in all[fn()=> (length xs === 2) Int.toString
              ,fn()=> #t(hd xs) =~= ~1.0
              ,fn()=> #t(hd (tl xs)) =~= 1.0]
        end)

   ,S"a sphere is behind the ray"
       (fn()=> let
          val r = ray(point(0.0, 0.0, 5.0), vec(0.0, 0.0, 1.0))
          val s = sphere()
          val xs = intersect(s, r)
        in all[fn()=> (length xs === 2) Int.toString
              ,fn()=> #t(hd xs) =~= ~6.0
              ,fn()=> #t(hd (tl xs)) =~= ~4.0]
        end)

   ,S"an intersection encapsulates t and object"
       (fn() => let
          val s = sphere ()
          val i = intersection (3.0, s)
        in all[fn()=> #object i == s
              ,fn()=> #t i =~= 3.0]
        end)

   ,S"intersect sets the object on the intersection"
       (fn() => let
          val r = ray(point(0.0, 0.0, ~5.0), vec(0.0, 0.0, 1.0))
          val s = sphere ()
          val xs = intersect (s, r)
        in all[fn()=> (length xs === 2) Int.toString
              ,fn()=> #object (hd xs) == s]
        end)
   ,S"identifies the nearest hit when all intersections have positive t"
       (fn()=> let
          val s = sphere ()
          val i1 = intersection (1.0, s)
          val i2 = intersection (2.0, s)
          val xs = [i2, i1]
          val h = Option.valOf (hit xs)
        in h isIntersection i1
        end)
   ,S"identifies the nearest positive hit when some intersections have negative t"
       (fn()=> let
          val s = sphere ()
          val i1 = intersection (~1.0, s)
          val i2 = intersection (2.0, s)
          val xs = [i2, i1]
          val h = Option.valOf (hit xs)
        in h isIntersection i2
        end)
   ,S"returns no hits when all intersections are negative"
       (fn()=> let
          val s = sphere ()
          val i1 = intersection (~1.0, s)
          val i2 = intersection (~2.0, s)
          val xs = [i2, i1]
        in Option.isSome (hit xs) == false
        end)
   ,S"the hit is always the smallest non-negative number"
       (fn()=> let
          val s = sphere ()
          val i1 = intersection(5.0, s)
          val i2 = intersection(7.0, s)
          val i3 = intersection(~3.0, s)
          val i4 = intersection(2.0, s)
          val h = Option.valOf (hit[i1, i2, i3, i4])
        in h isIntersection i4
        end)

   ,S"Translating a ray"
      (fn()=> let
         val r = ray(point(1.0, 2.0, 3.0), vec(0.0, 1.0, 0.0))
         val m = translation(3.0, 4.0, 5.0)
         val r2 = transform(r, m)
       in all[fn()=> #origin r2 isTuple point(4.0, 6.0, 8.0)
             ,fn()=> #direction r2 isTuple vec(0.0, 1.0, 0.0)
             ]
       end)
   ,S"Scaling a ray"
      (fn()=> let
         val r = ray(point(1.0, 2.0, 3.0), vec(0.0, 1.0, 0.0))
         val m = scaling(2.0, 3.0, 4.0)
         val r2 = transform(r, m)
       in all[fn()=> #origin r2 isTuple point(2.0, 6.0, 12.0)
             ,fn()=> #direction r2 isTuple vec(0.0, 3.0, 0.0)
             ]
       end)
   ,S"A sphere's default transformation"
      (fn()=> let
         val s = sphere ()
       in !(#transform s) =||= idMatrix
       end)
   ,S"Changing a sphere's transformation"
      (fn()=> let
         val s = sphere ()
         val t = translation(1.0, 2.0, 3.0)
         val _ = setTransform(s, t)
       in !(#transform s) =||= t
       end)
   ,S"Intersecting a scaled sphere with a ray"
     (fn()=> let
        val r = ray(point(0.0, 0.0, ~5.0), vec(0.0, 0.0, 1.0))
        val s = sphere ()
        val _ = setTransform(s, scaling(2.0, 2.0, 2.0))
        val xs = intersect(s, r)
      in all[fn()=> length xs == 2
            ,fn()=> #t (hd xs) =~= 3.0
            ,fn()=> #t (hd (tl xs)) =~= 7.0
            ]
      end)


]
