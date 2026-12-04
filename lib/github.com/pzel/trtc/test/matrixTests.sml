local
  val m = matrix[[1.0, 2.0, 3.0, 4.0]
                ,[5.5, 6.5, 7.5, 8.5]
                ,[9.0,10.0,11.0,12.0]
                ,[13.5,14.5,15.5,16.5]]
in
val _ = Assert.addTests "matrix operations" [
    T(fn()=> get m (0,0) =~= 1.0)
   ,T(fn()=> get m (0,3) =~= 4.0)
   ,T(fn()=> get m (3,2) =~= 15.5)
   ,It "does matrix equality"
       (fn()=> let val m1 = matrix[[1.0, 2.0]
                                  ,[3.0, 4.0]]
                   val m2 = matrix[[1.0, 2.0]
                                  ,[3.0, 4.0]]
               in m1 =||= m2 end)
   ,It "does matrix inequality"
       (fn()=> let val m1 = matrix[[1.01, 2.0]
                                  ,[3.0, 4.0]]
                   val m2 = matrix[[1.001, 2.0]
                                  ,[3.0, 4.0]]
               in m1 =//= m2 end)
   ,It "does 4x4 matrix multiplication"
       (fn()=> let val m1 = matrix[[1.0, 2.0, 3.0, 4.0]
                                  ,[5.0, 6.0, 7.0, 8.0]
                                  ,[9.0, 8.0, 7.0, 6.0]
                                  ,[5.0, 4.0, 3.0, 2.0]]
                   val m2 = matrix[[~2.0, 1.0, 2.0, 3.0]
                                  ,[3.0, 2.0, 1.0, ~1.0]
                                  ,[4.0, 3.0, 6.0, 5.0]
                                  ,[1.0, 2.0, 7.0, 8.0]]
               in mmul(m1,m2) =||= matrix[
                   [20.0, 22.0, 50.0, 48.0]
                 , [44.0, 54.0, 114.0, 108.0]
                 , [40.0, 58.0, 110.0, 102.0]
                 , [16.0, 26.0, 46.0, 42.0]] end)
   ,It "does 3x3 matrix multiplication"
       (fn()=> let val m1 = matrix[[1.0, 2.0, 3.0]
                                  ,[5.0, 6.0, 7.0]
                                  ,[9.0, 8.0, 7.0]]

                   val m2 = matrix[[~2.0, 1.0, 2.0]
                                  ,[3.0, 2.0, 1.0]
                                  ,[4.0, 3.0, 6.0]]
               in mmul(m1,m2) =||= matrix[
                   [16.0, 14.0, 22.0]
                 , [36.0, 38.0, 58.0]
                 , [34.0, 46.0, 68.0]] end)
   ,It "does matrix x vector multiplication"
       (fn()=> let
          val m = matrix[[1.0, 2.0, 3.0, 4.0]
                        ,[2.0, 4.0, 4.0, 2.0]
                        ,[8.0, 6.0, 4.0, 1.0]
                        ,[0.0, 0.0, 0.0, 1.0]]
          val v = tuple(1.0, 2.0, 3.0, 1.0)
        in mvmul(m,v) =@= tuple(18.0, 24.0, 33.0, 1.0)
        end)
   ,It "has 4x4 identity matrix"
       (fn()=> let
          val m = matrix[[1.0, 2.0, 3.0, 4.0]
                        ,[2.0, 4.0, 4.0, 2.0]
                        ,[8.0, 6.0, 4.0, 1.0]
                        ,[0.0, 0.0, 0.0, 1.0]]
        in mmul(m,idMatrix) =||= m
        end)
   ,It "matrix transposition"
       (fn()=> let
          val m = matrix[[0.0, 9.0, 3.0, 0.0]
                        ,[9.0, 8.0, 0.0, 8.0]
                        ,[1.0, 8.0, 5.0, 3.0]
                        ,[0.0, 0.0, 5.0, 8.0]]
        in transpose(m) =||= matrix[[0.0, 9.0, 1.0, 0.0]
                                   ,[9.0, 8.0, 8.0, 0.0]
                                   ,[3.0, 0.0, 5.0, 5.0]
                                   ,[0.0, 8.0, 3.0, 8.0]]
        end)
   ,It "matrix transposition handles uneven dimensions"
       (fn()=> let
          val m = matrix[[0.0, 9.0, 3.0, 0.0]
                        ,[9.0, 8.0, 0.0, 8.0]
                        ,[1.0, 8.0, 5.0, 3.0]]

        in transpose(m) =||= matrix[[0.0, 9.0, 1.0]
                                   ,[9.0, 8.0, 8.0]
                                   ,[3.0, 0.0, 5.0]
                                   ,[0.0, 8.0, 3.0]]
        end)
   ,It "transponsing idMatrix gives idMatrix"
       (fn()=> transpose idMatrix =||= idMatrix)
   ,It "can make a determinant of a 2x2 matrix"
       (fn()=> determinant\>matrix[[1.0,5.0],[~3.0,2.0]] =~= 17.0)
   ,It "can take a submatrix of a 3x3 matrix"
       (fn()=> let val a = matrix[[1.0, 5.0, 0.0]
                                 ,[~3.0, 2.0, 7.0]
                                 ,[0.0, 6.0, ~3.0]]
               in submatrix(a, 0, 2) =||=
                           matrix[[~3.0, 2.0]
                                 ,[0.0, 6.0]]
               end)
   ,It "can take a submatrix of a 4x4 matrix"
       (fn()=> let val a = matrix[[~6.0, 1.0, 1.0, 6.0]
                                 ,[~8.0, 5.0, 8.0, 6.0]
                                 ,[~1.0, 0.0, 8.0, 2.0]
                                 ,[~7.0, 1.0, ~1.0, 1.0]]
               in submatrix(a, 2, 1) =||=
                           matrix[[~6.0, 1.0, 6.0]
                                 ,[~8.0, 8.0, 6.0]
                                 ,[~7.0, ~1.0, 1.0]]
               end)
   ,It "can take a minor"
       (fn()=> let val m = matrix[[3.0, 5.0, 0.0]
                                 ,[2.0, ~1.0, ~7.0]
                                 ,[6.0, ~1.0, 5.0]]
                   val b = submatrix(m, 1, 0)
               in all[fn() => determinant b =~= 25.0
                     ,fn() => minor(m, 1, 0) =~= 25.0]
               end)
   ,It "calculates a cofactor of a 3x3 matrix"
       (fn()=> let val m = matrix[[3.0, 5.0, 0.0]
                                 ,[2.0, ~1.0, ~7.0]
                                 ,[6.0, ~1.0, 5.0]]
               in all[fn()=> minor(m,0,0) =~= ~12.0
                     ,fn()=> cofactor(m,0,0) =~= ~12.0
                     ,fn()=> minor(m,1,0) =~= 25.0
                     ,fn()=> cofactor(m,1,0) =~= ~25.0]
               end)
   ,It "calculates the determinant of a 3x3 matrix"
       (fn()=> let val m = matrix[[1.0, 2.0, 6.0]
                                 ,[~5.0, 8.0, ~4.0]
                                 ,[2.0, 6.0, 4.0]]
               in all[fn()=> cofactor(m, 0, 0) =~= 56.0
                     ,fn()=> cofactor(m, 0, 1) =~= 12.0
                     ,fn()=> cofactor(m, 0, 2) =~= ~46.0
                     ,fn()=> determinant(m) =~= ~196.0]
               end)
   ,It "calculates the determinant of a 4x4 matrix"
       (fn()=> let val m = matrix[[~2.0, ~8.0, 3.0, 5.0]
                                 ,[~3.0, 1.0, 7.0, 3.0]
                                 ,[1.0, 2.0, ~9.0, 6.0]
                                 ,[~6.0, 7.0, 7.0, ~9.0]]
               in all[fn()=> cofactor(m, 0, 0) =~= 690.0
                     ,fn()=> cofactor(m, 0, 1) =~= 447.0
                     ,fn()=> cofactor(m, 0, 2) =~= 210.0
                     ,fn()=> cofactor(m, 0, 3) =~= 51.0
                     ,fn()=> determinant(m) =~= ~4071.0]
               end)

  ]
end
