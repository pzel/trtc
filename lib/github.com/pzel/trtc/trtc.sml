fun printErr s = ( TextIO.output(TextIO.stdErr, s^"\n")
                 ; TextIO.flushOut TextIO.stdErr)

val i2s = Int.toString;
val EPSILON = 0.000001;

type tuple = {x:real, y: real, z: real, w: real}
type vec = tuple
type point = tuple

fun tuple(x,y,z,w) = {x=x,y=y,z=z,w=w}
fun point(x,y,z)   = {x=x,y=y,z=z,w=1.0}
fun vec(x,y,z)     = {x=x,y=y,z=z,w=0.0}

fun add ({x=ax,y=ay,z=az,w=aw}: tuple,
         {x=bx,y=by,z=bz,w=bw}: tuple) : tuple =
  tuple(ax+bx, ay+by, az+bz, aw+bw)

fun sub ({x=ax,y=ay,z=az,w=aw}: tuple,
         {x=bx,y=by,z=bz,w=bw}: tuple) : tuple =
  tuple(ax-bx, ay-by, az-bz, aw-bw)

fun neg ({x,y,z,w}: tuple) : tuple =
  tuple(~x, ~y, ~z, ~w)

fun scale ({x,y,z,w}: tuple, r: real) : tuple =
  tuple(x*r, y*r, z*r, w*r)

fun divide ({x,y,z,w}: tuple, r: real) : tuple =
  tuple(x/r, y/r, z/r, w/r)

fun divide ({x,y,z,w}: tuple, r: real) : tuple =
  let val v = 1.0/r in tuple(x*v, y*v, z*v, w*v) end

fun mag ({x,y,z,w}: tuple) : real =
  let val sq = Math.pow /> 2.0
  in Math.sqrt(sq x + sq y + sq z + sq w) end

fun normalize (t as {x,y,z,w}: tuple) : tuple =
  let val m = 1.0 / mag t
  in tuple(x * m, y * m, z * m, w * m) end

fun dot ({x=ax,y=ay,z=az,w=aw}: tuple,
         {x=bx,y=by,z=bz,w=bw}: tuple) : real =
  ax * bx + ay * by + az * bz + aw * bw

fun xprod ({x=ax,y=ay,z=az,...}: tuple,
           {x=bx,y=by,z=bz,...}: tuple) : tuple =
  vec(ay * bz - az * by,
      az * bx - ax * bz,
      ax * by - ay * bx)

fun tupleEq (t: tuple, u: tuple) : bool =
  Real.==(#x t,# x u) andalso
  Real.==(#y t,# y u) andalso
  Real.==(#z t,# z u) andalso
  Real.==(#w t,# w u)

fun tupleToString ({x,y,z,w}: tuple) =
  let val r = Real.toString
  in "("^r x^", "^r y^", "^r z^", "^r w^")"
  end

fun isVector ({w, ...}:tuple) = Real.==(w,0.0)
fun isPoint ({w, ...}:tuple) = Real.==(w,1.0)

type color = {r:real, g: real, b: real}
fun color(r,g,b) = {r=r,g=g,b=b}

fun colorAdd (c1: color, c2: color) : color =
  color( #r c1 + #r c2
       , #g c1 + #g c2
       , #b c1 + #b c2)

fun colorSub (c1: color, c2: color) : color =
  color( #r c1 - #r c2
       , #g c1 - #g c2
       , #b c1 - #b c2)

fun colorMul (c1: color, c2: color) : color =
  color( #r c1 * #r c2
       , #g c1 * #g c2
       , #b c1 * #b c2)

fun colorEq (t: color, u: color) : bool =
  let val s = Real.toString in
    (s \> #r t) = (s \> #r u) andalso
    (s \> #g t) = (s \> #g u) andalso
    (s \> #b t) = (s \> #b u) end

fun colorToString ({r,g,b}: color) =
  let val s = Real.toString
  in "("^ s r ^", "^ s g ^", " ^s b ^")"
  end

fun colorToPPM ({r,g,b} : color) : string  =
  let fun r2s r = Real.max(0.0, Real.min(255.0, r * 255.0))
                  >| Real.round
                  >| Int.toString
  in r2s r ^" "^ r2s g ^" "^ r2s b
  end


type matrix = real Array2.array

val matrix = Array2.fromList;

fun get (m: matrix) (row, col) = Array2.sub(m, row, col);

fun matrixEq (m: matrix, n: matrix) =
  Array2.foldi
    Array2.RowMajor
    (fn (r,c,el,acc) => acc andalso abs(Array2.sub(n, r,c) - el) < EPSILON)
    true
    {base=m, col=0, row=0, ncols=NONE, nrows=NONE};

fun mmul (a: matrix, b: matrix) : matrix =
  let val m = get a
      val n = get b
      val rows = Array2.nRows b
      fun idxs 2 = [0,1]
         |idxs 3 = [0,1,2]
         |idxs 4 = [0,1,2,3]
         |idxs n = raise Fail ("MMUL SIZE: "^i2s n)
      fun c (row,col) = foldl (fn(i,s)=>s+m(row,i)*n(i,col)) 0.0 (idxs rows)
  in
    Array2.tabulate Array2.RowMajor
                    (rows, Array2.nCols b, c)
  end

fun mvmul (m1: matrix, v: tuple) : tuple = let
  val  m2 = matrix[[#x v]
                  ,[#y v]
                  ,[#z v]
                  ,[#w v]]
  val res = mmul(m1, m2)
  val r = get res
in tuple(r (0,0), r (1,0), r (2,0), r (3,0)) end

val idMatrix : matrix = 
  matrix[[1.0, 0.0, 0.0, 0.0]
        ,[0.0, 1.0, 0.0, 0.0]
        ,[0.0, 0.0, 1.0, 0.0]
        ,[0.0, 0.0, 0.0, 1.0]]

type canvas = color Array2.array

fun canvas (width: int, height: int) : canvas =
  Array2.array(height, width, color(0.0, 0.0, 0.0))

val width = Array2.nCols
val height = Array2.nRows

fun writePixel (canvas: canvas, x: int, y: int, c: color) : canvas =
  (Array2.update(canvas, y, x, c)
   handle Subscript => printErr("writePixel out of bounds: "
                                ^ PolyML.makestring (x,y))
  ; canvas)

fun pixelAt (canvas: canvas, x: int, y: int) : color =
  Array2.sub(canvas, y, x);

fun v2l v = Vector.foldr op:: [] v

fun split n l = let
  fun split0 0 l acc = (rev acc, l)
    | split0 n [] acc = (rev acc, [])
    | split0 n (x::xs) acc = split0 (n-1) xs (x::acc)
in split0 n l [] end;

fun chunksOf n [] = []
  | chunksOf n l = let val (ante,post) = split n l
                   in ante :: chunksOf n post end;

fun toPPM (canvas: canvas) : string list =
  let val i2s = Int.toString
      fun r i = Array2.row (canvas, i)
      val rows = List.tabulate(height canvas, r)
      val header = ["P3",
                    (i2s \> width canvas)
                    ^ " " ^ (i2s \> height canvas),
                    "255"]
      fun rowToS v =
        v2l v
        >| (map colorToPPM)
        >| (chunksOf 5)
        >| map (String.concatWith " ")
        >| String.concatWith "\n"
      val lines = map rowToS rows
  in
    header @ lines
  end

fun writePPM (ppm: string list) : unit =
  let open TextIO
      val out = openOut "output.ppm"
      fun write s = (output(out, s) ; output(out, "\n"))
      val _ = List.app write ppm
      val _ = closeOut out
  in () end
