val _ = Assert.addTests "color tests" [
    T(fn()=> #r {r = ~0.5, g=0.4, b=1.7} =~= ~0.5)
   ,T(fn()=> #r \> color(~0.5, 0.4, 1.7) =~= ~0.5)
   ,T(fn()=> colorAdd(color(0.9, 0.6, 0.75),
                      color(0.7, 0.1, 0.25))
                     =*= color(1.6, 0.7, 1.0))
   ,T(fn()=> colorSub(color(0.9, 0.6, 0.75),
                      color(0.7, 0.1, 0.25))
                     =*= color(0.2, 0.5, 0.5))
   ,T(fn()=> colorMul(color(1.0, 0.2, 0.4),
                      color(0.9, 2.0, 0.1))
                     =*= color(0.9, 0.4, 0.04))
  ]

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
]
