local
  val m = matrix[[1.0, 2.0, 3.0, 4.0]
                ,[5.5, 6.5, 7.5, 8.5]
                ,[9.0,10.0,11.0,12.0]
                ,[13.5,14.5,15.5,16.5]]
  fun mk (easy: int list list) =
    matrix (map (map Real.fromInt) easy);
in
val _ = Assert.addTests "matrix operations" [
    T(fn()=> get m (0,0) =~= 1.0)
   ,T(fn()=> get m (0,3) =~= 4.0)
   ,T(fn()=> get m (3,2) =~= 15.5)
   ,It "does matrix equality"
       (fn()=> let val m1 = mk[[1, 2]
                              ,[3, 4]]
                   val m2 = mk[[1, 2]
                              ,[3, 4]]
               in m1 =||= m2 end)
   ,It "does matrix inequality"
       (fn()=> let val m1 = mk[[11, 2]
                              ,[3, 4]]
                   val m2 = mk[[101, 2]
                              ,[3, 4]]
               in m1 =//= m2 end)
   ,It "does 4x4 matrix multiplication"
       (fn()=> let val m1 = mk[[1, 2, 3, 4]
                              ,[5, 6, 7, 8]
                              ,[9, 8, 7, 6]
                              ,[5, 4, 3, 2]]
                   val m2 = mk[[~2, 1, 2, 3]
                              ,[3, 2, 1, ~1]
                              ,[4, 3, 6, 5]
                              ,[1, 2, 7, 8]]
               in mmul(m1,m2) =||= mk[
                   [20, 22, 50, 48]
                 , [44, 54, 114, 108]
                 , [40, 58, 110, 102]
                 , [16, 26, 46, 42]] end)
   ,It "does 3x3 matrix multiplication"
       (fn()=> let val m1 = mk[[1, 2, 3]
                              ,[5, 6, 7]
                              ,[9, 8, 7]]

                   val m2 = mk[[~2, 1, 2]
                              ,[3, 2, 1]
                              ,[4, 3, 6]]
               in mmul(m1,m2) =||= mk[
                   [16, 14, 22]
                 , [36, 38, 58]
                 , [34, 46, 68]] end)
   ,It "does matrix x vector multiplication"
       (fn()=> let
          val m = mk[[1, 2, 3, 4]
                    ,[2, 4, 4, 2]
                    ,[8, 6, 4, 1]
                    ,[0, 0, 0, 1]]
          val v = tuple(1.0, 2.0, 3.0, 1.0)
        in mvmul(m,v) =@= tuple(18.0, 24.0, 33.0, 1.0)
        end)
   ,It "has 4x4 identity matrix"
       (fn()=> let
          val m = mk[[1, 2, 3, 4]
                    ,[2, 4, 4, 2]
                    ,[8, 6, 4, 1]
                    ,[0, 0, 0, 1]]
        in mmul(m,idMatrix) =||= m
        end)
   ,It "matrix transposition"
       (fn()=> let
          val m = mk[[0, 9, 3, 0]
                    ,[9, 8, 0, 8]
                    ,[1, 8, 5, 3]
                    ,[0, 0, 5, 8]]
        in transpose(m) =||= mk[[0, 9, 1, 0]
                               ,[9, 8, 8, 0]
                               ,[3, 0, 5, 5]
                               ,[0, 8, 3, 8]]
        end)
   ,It "matrix transposition handles uneven dimensions"
       (fn()=> let
          val m = mk[[0, 9, 3, 0]
                    ,[9, 8, 0, 8]
                    ,[1, 8, 5, 3]]

        in transpose(m) =||= mk[[0, 9, 1]
                               ,[9, 8, 8]
                               ,[3, 0, 5]
                               ,[0, 8, 3]]
        end)
   ,It "transponsing idMatrix gives idMatrix"
       (fn()=> transpose idMatrix =||= idMatrix)
   ,It "can make a determinant of a 2x2 matrix"
       (fn()=> determinant\>mk[[1,5],[~3,2]] =~= 17.0)
   ,It "can take a submatrix of a 3x3 matrix"
       (fn()=> let val a = mk[[1, 5, 0]
                             ,[~3, 2, 7]
                             ,[0, 6, ~3]]
               in submatrix(a, 0, 2) =||=
                           mk[[~3, 2]
                             ,[0, 6]]
               end)
   ,It "can take a submatrix of a 4x4 matrix"
       (fn()=> let val a = mk[[~6, 1, 1, 6]
                             ,[~8, 5, 8, 6]
                             ,[~1, 0, 8, 2]
                             ,[~7, 1, ~1, 1]]
               in submatrix(a, 2, 1) =||=
                           mk[[~6, 1, 6]
                             ,[~8, 8, 6]
                             ,[~7, ~1, 1]]
               end)
   ,It "can take a minor"
       (fn()=> let val m = mk[[3, 5, 0]
                             ,[2, ~1, ~7]
                             ,[6, ~1, 5]]
                   val b = submatrix(m, 1, 0)
               in all[fn() => determinant b =~= 25.0
                     ,fn() => minor(m, 1, 0) =~= 25.0]
               end)
   ,It "calculates a cofactor of a 3x3 matrix"
       (fn()=> let val m = mk[[3, 5, 0]
                             ,[2, ~1, ~7]
                             ,[6, ~1, 5]]
               in all[fn()=> minor(m,0,0) =~= ~12.0
                     ,fn()=> cofactor(m,0,0) =~= ~12.0
                     ,fn()=> minor(m,1,0) =~= 25.0
                     ,fn()=> cofactor(m,1,0) =~= ~25.0]
               end)
   ,It "calculates the determinant of a 3x3 matrix"
       (fn()=> let val m = mk[[1, 2, 6]
                             ,[~5, 8, ~4]
                             ,[2, 6, 4]]
               in all[fn()=> cofactor(m, 0, 0) =~= 56.0
                     ,fn()=> cofactor(m, 0, 1) =~= 12.0
                     ,fn()=> cofactor(m, 0, 2) =~= ~46.0
                     ,fn()=> determinant(m) =~= ~196.0]
               end)
   ,It "calculates the determinant of a 4x4 matrix"
       (fn()=> let val m = mk[[~2, ~8, 3, 5]
                             ,[~3, 1, 7, 3]
                             ,[1, 2, ~9, 6]
                             ,[~6, 7, 7, ~9]]
               in all[fn()=> cofactor(m, 0, 0) =~= 690.0
                     ,fn()=> cofactor(m, 0, 1) =~= 447.0
                     ,fn()=> cofactor(m, 0, 2) =~= 210.0
                     ,fn()=> cofactor(m, 0, 3) =~= 51.0
                     ,fn()=> determinant(m) =~= ~4071.0]
               end)
   ,It "can tell if a matrix is invertible"
       (fn() => (invertible(mk[[6, 4, 4, 4]
                              ,[5, 5, 7, 6]
                              ,[4, ~9, 3, ~7]
                              ,[9, 1, 7, ~6]]) === true)
                  PolyML.makestring)
   ,It "can tell if a matrix is not invertible"
       (fn() => (invertible(mk[[~4, 2, ~2, ~3]
                              ,[9, 6, 2, 6]
                              ,[0, ~5, 1, ~5]
                              ,[0, 0, 0, 0]]) === false)
                  PolyML.makestring)

  ]
end
