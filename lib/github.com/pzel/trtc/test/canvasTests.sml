val _ = Assert.addTests "canvas tests" [
    T(fn()=> (width \> canvas(10,20) === 10)
               PolyML.makestring)
   ,T(fn()=> (height \> canvas(10,20) === 20)
               PolyML.makestring)
   ,T(fn()=> let
        open Array2;
        val black = color(0.0, 0.0, 0.0);
        fun pred (a,x) = colorEq(a, black) andalso x;
        val allBlack = fold RowMajor pred true;
      in
        allBlack \> canvas(10,20) === true
      end PolyML.makestring)
   ,T(fn()=> let
        val c = canvas(10,10)
        val red = color(1.0, 0.0, 0.0)
        val _ = writePixel(c, 2, 3, red)
      in pixelAt(c, 2, 3) =*= red
      end)
   ,It "ignores points outside canvas"(
      fn()=> let val c = canvas(10,10)
                 val _ = writePixel(c,100, 100, color(0.0, 1.0, 1.0))
             in Assert.succeed "Didn't crash"
             end)
]

val _ = Assert.addTests "ppm tests" [
    T(fn()=> let
        val c = canvas(5,3)
        val ppm = toPPM(c)
      in List.take(ppm, 3) === ["P3", "5 3", "255"]
      end PolyML.makestring)
   ,T(fn()=> let
        val c = canvas(5,3)
        val _ = writePixel(c, 0, 0, color(1.5, 0.0, 0.0))
        val _ = writePixel(c, 2, 1, color(0.0, 0.5, 0.0))
        val _ = writePixel(c, 4, 2, color(~0.5, 0.0, 1.0))
        val ppm = toPPM(c)
      in List.take(ppm, 6) === [
          "P3", "5 3", "255",
          "255 0 0 0 0 0 0 0 0 0 0 0 0 0 0",
          "0 0 0 0 0 0 0 128 0 0 0 0 0 0 0",
          "0 0 0 0 0 0 0 0 0 0 0 0 0 0 255"]
      end PolyML.makestring)

]
