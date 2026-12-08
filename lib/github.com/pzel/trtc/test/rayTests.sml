val _ = Assert.addTests "ray tests" [
    It "can be created and queried"
       (fn()=> let val origin = point(1.0, 2.0, 3.0)
                   val direction = vec(4.0, 5.0, 6.0)
                   val r = ray(origin, direction)
               in all[fn()=> #origin r =@= origin
                     ,fn()=> #direction r =@= direction] end)
   ,It "can compute a point from a distance"
       (fn()=> let val r = ray(point(2.0, 3.0, 4.0), vec(1.0, 0.0, 0.0))
               in all[fn()=> position(r, 0.0) =@= point(2.0, 3.0, 4.0)
                     ,fn()=> position(r, 1.0) =@= point(3.0, 3.0, 4.0)
                     ,fn()=> position(r, ~1.0) =@= point(1.0, 3.0, 4.0)
                     ,fn()=> position(r, 2.5) =@= point(4.5, 3.0, 4.0)] end)
  ]
