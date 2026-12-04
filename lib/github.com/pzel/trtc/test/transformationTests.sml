local
  fun mk (easy: int list list) =
    matrix (map (map Real.fromInt) easy);
in
val _ = Assert.addTests "matrix transformations" [
    It "moves a point by a translation matrix"
       (fn() => let val t = translation(5.0, ~3.0, 2.0)
                    val p = point(~3.0, 4.0, 5.0)
                in t |* p =@= point(2.0, 1.0, 7.0)
                end)
   ,It "scales a point by a scaling matrix"
       (fn() => let val t = scaling(2.0, 3.0, 4.0)
                    val p = point(~4.0, 6.0, 8.0)
                in t |* p =@= point(~8.0, 18.0, 32.0)
                end)
   ,It "scales a vector by a scaling matrix"
       (fn() => let val t = scaling(2.0, 3.0, 4.0)
                    val p = vec(~4.0, 6.0, 8.0)
                in t |* p =@= vec(~8.0, 18.0, 32.0)
                end)
]
end
