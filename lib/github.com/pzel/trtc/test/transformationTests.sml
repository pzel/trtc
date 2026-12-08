local
  fun mk (easy: int list list) =
    matrix (map (map Real.fromInt) easy);
in
val _ = Assert.addTests "matrix transformations" [
    It "moves a point by a translation matrix"
       (fn()=> let val t = translation(5.0, ~3.0, 2.0)
                   val p = point(~3.0, 4.0, 5.0)
               in t |* p =@= point(2.0, 1.0, 7.0)
               end)
   ,It "moves a point the other way by an inverted translation matrix"
       (fn()=> let val t = translation(5.0, ~3.0, 2.0)
                   val p = point(~3.0, 4.0, 5.0)
               in inverse t |* p =@= point(~8.0, 7.0, 3.0)
               end)
   ,It "scales a point by a scaling matrix"
       (fn()=> let val t = scaling(2.0, 3.0, 4.0)
                   val p = point(~4.0, 6.0, 8.0)
               in t |* p =@= point(~8.0, 18.0, 32.0)
               end)
   ,It "scales a vector by a scaling matrix"
       (fn()=> let val t = scaling(2.0, 3.0, 4.0)
                   val p = vec(~4.0, 6.0, 8.0)
               in t |* p =@= vec(~8.0, 18.0, 32.0)
               end)
   ,It "shrinks a vector by an inverted scaling matrix"
       (fn()=> let val t = scaling(2.0, 3.0, 4.0)
                   val v = vec(~4.0, 6.0, 8.0)
               in inverse t |* v =@= vec(~2.0, 2.0, 2.0)
               end)

   ,It "reflects a vector by a negative scaling param"
       (fn()=> let val t = scaling(~1.0, 1.0, 1.0)
                   val v = vec(~4.0, 6.0, 8.0)
               in t |* v =@= vec(4.0, 6.0, 8.0)
               end)
   ,It "rotates a point around the x axis"
       (fn()=> let val p = point(0.0, 1.0, 0.0)
                   val halfQuarter = rotationX(Math.pi / 4.0)
                   val fullQuarter = rotationX(Math.pi / 2.0)
                   val s = Math.sqrt(2.0)/2.0
               in all[fn()=> halfQuarter |* p =@= point(0.0, s, s)
                     ,fn()=> fullQuarter |* p =@= point(0.0, 0.0, 1.0)
                     ]
               end)
   ,It "rotates a point around the y axis"
       (fn()=> let val p = point(0.0, 0.0, 1.0)
                   val halfQuarter = rotationY(Math.pi / 4.0)
                   val fullQuarter = rotationY(Math.pi / 2.0)
                   val s = Math.sqrt(2.0)/2.0
               in all[fn()=> halfQuarter |* p =@= point(s, 0.0, s)
                     ,fn()=> fullQuarter |* p =@= point(1.0, 0.0, 0.0)
                     ]
               end)
   ,It "rotates a point around the z axis"
       (fn()=> let val p = point(0.0, 1.0, 0.0)
                   val halfQuarter = rotationZ(Math.pi / 4.0)
                   val fullQuarter = rotationZ(Math.pi / 2.0)
                   val s = Math.sqrt(2.0)/2.0
               in all[fn()=> halfQuarter |* p =@= point(~s, s, 0.0)
                     ,fn()=> fullQuarter |* p =@= point(~1.0, 0.0, 0.0)
                     ]
               end)
   ,It "shears x in proportion to y"
       (fn()=> let val p = point(2.0, 3.0, 4.0)
                   val t = shearing(1.0, 0.0, 0.0, 0.0, 0.0, 0.0)
               in t |* p =@= point(5.0, 3.0, 4.0)
               end)
   ,It "shears x in proportion to z"
       (fn()=> let val p = point(2.0, 3.0, 4.0)
                   val t = shearing(0.0, 1.0, 0.0, 0.0, 0.0, 0.0)
               in t |* p =@= point(6.0, 3.0, 4.0)
               end)
   ,It "shears y in proportion to z"
       (fn()=> let val p = point(2.0, 3.0, 4.0)
                   val t = shearing(0.0, 0.0, 1.0, 0.0, 0.0, 0.0)
               in t |* p =@= point(2.0, 5.0, 4.0)
               end)
   ,It "shears y in proportion to z"
       (fn()=> let val p = point(2.0, 3.0, 4.0)
                   val t = shearing(0.0, 0.0, 0.0, 1.0, 0.0, 0.0)
               in t |* p =@= point(2.0, 7.0, 4.0)
               end)
   ,It "shears z in proportion to x"
       (fn()=> let val p = point(2.0, 3.0, 4.0)
                   val t = shearing(0.0, 0.0, 0.0, 0.0, 1.0, 0.0)
               in t |* p =@= point(2.0, 3.0, 6.0)
               end)
   ,It "shears z in proportion to y"
       (fn()=> let val p = point(2.0, 3.0, 4.0)
                   val t = shearing(0.0, 0.0, 0.0, 0.0, 0.0, 1.0)
               in t |* p =@= point(2.0, 3.0, 7.0)
               end)
   ,It "applies transformations in sequence"
       (fn()=> let val p = point(1.0, 0.0, 1.0)
                   val a = rotationX(Math.pi/2.0)
                   val b = scaling(5.0, 5.0, 5.0)
                   val c = translation(10.0, 5.0, 7.0)
                   val p2 = a |* p
                   val p3 = b |* p2
                   val p4 = c |* p3
               in p4 =@= point(15.0, 0.0, 7.0)
               end)
   ,It "composes transformations"
       (fn()=> let val p = point(1.0, 0.0, 1.0)
                   val a = rotationX(Math.pi/2.0)
                   val b = scaling(5.0, 5.0, 5.0)
                   val c = translation(10.0, 5.0, 7.0)
                   val p4 = (c |*| b |*| a) |* p
               in p4 =@= point(15.0, 0.0, 7.0)
               end)

       ]
end
