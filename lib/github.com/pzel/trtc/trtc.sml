(* compiler stuf *)
val _ = PolyML.Compiler.languageExtensions := true;
val _ = PolyML.Compiler.reportDiscardFunction := true;
val _ = PolyML.Compiler.reportDiscardNonUnit := true;
val _ = PolyML.Compiler.reportExhaustiveHandlers := false;
val _ = PolyML.Compiler.reportUnreferencedIds := true;
val _ = PolyML.Compiler.timing := true;
val _ = PolyML.Compiler.allocationProfiling := true;


fun printErr s = ( TextIO.output(TextIO.stdErr, s^"\n")
                 ; TextIO.flushOut TextIO.stdErr)

fun iota n = List.tabulate(n, id)
val i2s = Int.toString;
val EPSILON = 0.00001;
val sqrt = Math.sqrt;

fun =` (r1: real, r2: real) : bool = abs(r1-r2) < EPSILON;
infix 3 =`

infix 7 |*| |*

type uniqueId = unit ref
fun mkId () = ref ()

type tuple = {x:real, y: real, z: real, w: real}
type vec = tuple
type point = tuple

fun tuple(x,y,z,w) = {x=x,y=y,z=z,w=w}
fun point(x,y,z)   = {x=x,y=y,z=z,w=1.0}
fun vec(x,y,z)     = {x=x,y=y,z=z,w=0.0}

type ray = {origin: tuple, direction: tuple}
fun ray (origin, direction) : ray = {origin=origin, direction=direction}

type color = {r:real, g: real, b: real}
fun color(r,g,b) = {r=r,g=g,b=b}

type matrix = real Array2.array

type sphere = {id: uniqueId, transform: matrix ref}

type intersection = {t:real, object: sphere}
fun intersection (r:real, s: sphere) : intersection = {t=r, object=s}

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
  in sqrt(sq x + sq y + sq z + sq w) end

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
  #x t =` #x u andalso
  #y t =` #y u andalso
  #z t =` #z u andalso
  #w t =` #w u

fun tupleToString ({x,y,z,w}: tuple) =
  let val r = Real.toString
  in "("^r x^", "^r y^", "^r z^", "^r w^")"
  end

fun isVector ({w, ...}:tuple) = Real.==(w,0.0)
fun isPoint ({w, ...}:tuple) = Real.==(w,1.0)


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
    #r t =` #r u andalso
    #g t =` #g u andalso
    #b t =` #b u

fun colorToString ({r,g,b}: color) =
  let val s = Real.toString
  in "("^ s r ^", "^ s g ^", " ^s b ^")"
  end

fun colorToPPM ({r,g,b} : color) : string  =
  let fun r2s r = Real.max(0.0, Real.min(255.0, r * 255.0))
                  >| Real.round
                  >| i2s
  in r2s r ^" "^ r2s g ^" "^ r2s b
  end


val matrix = Array2.fromList
val nCols = Array2.nCols
val nRows = Array2.nRows
val sin = Math.sin
val cos = Math.cos

fun entire a = {base=a, col=0, row=0, ncols=NONE, nrows=NONE}
fun tab (r,c,f) = Array2.tabulate Array2.RowMajor (r,c,f)
fun modify a f = Array2.modifyi Array2.RowMajor f (entire a)

(* traversal -> (int * int * 'a -> 'a) -> 'a ?.Array2.region -> unit *)

fun get (m: matrix) (row, col) = Array2.sub(m, row, col);

fun matrixEq (m: matrix, n: matrix) =
  Array2.foldi
    Array2.RowMajor
    (fn (r,c,el,acc) =>acc andalso Array2.sub(n, r,c) =` el)
    true
    (entire m);

fun mmul (a: matrix, b: matrix) : matrix = let
  val (m,n,rows) = (get a, get b, nRows b)
  fun idxs 2 = [0,1]
     |idxs 3 = [0,1,2]
     |idxs 4 = [0,1,2,3]
     |idxs n = raise Fail ("MMUL SIZE: "^i2s n)
  fun c (row,col) = foldl (fn(i,s)=>s+m(row,i)*n(i,col)) 0.0 (idxs rows)
in tab (rows, nCols b, c) end

fun op |*| (a,b) = mmul(a,b)

fun mvmul (m1: matrix, v: tuple) : tuple = let
  val r = get \> mmul(m1, matrix[[#x v],[#y v],[#z v],[#w v]])
in tuple(r (0,0),r (1,0),r (2,0),r (3,0)) end

fun op |* (a,b) = mvmul(a,b)

fun transpose (m: matrix) : matrix =
  tab (nCols m, nRows m,
       fn(row, col) => get m (col, row))

val idMatrix : matrix =
  matrix[[1.0, 0.0, 0.0, 0.0]
        ,[0.0, 1.0, 0.0, 0.0]
        ,[0.0, 0.0, 1.0, 0.0]
        ,[0.0, 0.0, 0.0, 1.0]]

fun submatrix (a: matrix, row: int, col: int) : matrix =
  tab (nRows a -1, nCols a -1,
       fn(r,c) => Array2.sub(a,
                             if r >= row then r+1 else r,
                             if c >= col then c+1 else c))

fun determinant (a: matrix) : real = let
  val m = get a in
  case (nRows a, nCols a)
   of (1,1) => get a (0,0) (* n is the determinant of 1-d matrix [n] *)
    | (2,2) => m(0,0) * m(1,1) - m(0,1) * m(1,0)
    | (_,_) => Vector.foldli
                 (fn(col,el,acc) => m(0, col) * cofactor(a, 0, col) + acc)
                 0.0
                 (Array2.row(a, 0)) end
and minor (m,r,c) = determinant (submatrix(m,r,c))
and cofactor (m: matrix, row: int, col: int) : real =
  if ((row+col) mod 2 = 1)
  then ~(minor(m,row,col))
  else minor(m,row,col);

fun invertible (m: matrix) : bool =
  not (determinant m =` 0.0);

fun inverse (m: matrix) : matrix = let
  val d = determinant m
in if d =` 0.0
  then raise Fail ("not invertible:"^PolyML.makestring m)
  else tab (nCols m, nRows m, (* implicitly transpose *)
            fn(row, col) =>  cofactor(m, col, row) / d)
end

fun translation (x, y, z) =
  matrix[[1.0, 0.0, 0.0, x]
        ,[0.0, 1.0, 0.0, y]
        ,[0.0, 0.0, 1.0, z]
        ,[0.0, 0.0, 0.0, 1.0]]

fun scaling (x, y, z) =
  matrix[[x, 0.0, 0.0, 0.0]
        ,[0.0, y, 0.0, 0.0]
        ,[0.0, 0.0, z, 0.0]
        ,[0.0, 0.0, 0.0, 1.0]]

fun rotationX (r) =
  matrix[[1.0, 0.0, 0.0, 0.0]
        ,[0.0, cos r, ~(sin r), 0.0]
        ,[0.0, sin r, cos r, 0.0]
        ,[0.0, 0.0, 0.0, 1.0]]

fun rotationY (r) =
  matrix[[cos r, 0.0, sin r, 0.0]
        ,[0.0, 1.0, 0.0, 0.0]
        ,[~(sin r), 0.0, cos r, 0.0]
        ,[0.0, 0.0, 0.0, 1.0]]

fun rotationZ (r) =
  matrix[[cos r, ~(sin r), 0.0, 0.0]
        ,[sin r, cos r, 0.0, 0.0]
        ,[0.0, 0.0, 1.0, 0.0]
        ,[0.0, 0.0, 0.0, 1.0]]

fun shearing (xy, xz, yx, yz, zx, zy) =
  matrix[[1.0, xy, xz, 0.0]
        ,[yx, 1.0, yz, 0.0]
        ,[zx, zy, 1.0, 0.0]
        ,[0.0, 0.0, 0.0, 1.0]]

fun sphere () = {id=mkId(), transform=ref idMatrix}
fun setTransform (s: sphere, t: matrix) : unit = (#transform s) := t

fun position (r: ray, t: real) : tuple = add(#origin r,
                                             scale(#direction r, t))

fun transform ({origin, direction}: ray, m: matrix) : ray =
  ray(m |* origin,
      m |* direction)

fun intersect (s: sphere, r: ray) : intersection list = let
  infix dot sub
  val st = inverse \> ! (#transform s)
  val {origin,direction} = transform(r, st)
  val sphereToRay = origin sub (point(0.0, 0.0, 0.0))
  val a = direction dot direction
  val b = 2.0 * (direction dot sphereToRay)
  val c = (sphereToRay dot sphereToRay) - 1.0
  val discriminant = (b*b) - (4.0 * a * c)
in if discriminant < 0.0
   then []
   else [intersection((~b - sqrt discriminant) / (2.0*a), s)
        ,intersection((~b + sqrt discriminant) / (2.0*a), s)]
end

fun intersectionEq (i1: intersection, i2: intersection) : bool =
  #t i1 =` #t i2 andalso #object i1 = #object i2

fun intersectionToString (i: intersection) : string =
  PolyML.makestring i
(* O(n) *)
fun hit ([] : intersection list) = NONE
  | hit (i::is) = hit'(i,is)
and hit' (i as {t,...}, []) = if t > 0.0 then SOME i else NONE
  | hit' (i1 as {t=t1,...}, ((i2 as {t=t2,...})::rest)) =
    if 0.0 < t2 andalso t2 < t1 then hit'(i2, rest)
    else hit'(i1, rest)

type canvas = color Array2.array

fun canvas (width: int, height: int) : canvas =
  Array2.array(height, width, color(0.0, 0.0, 0.0))

val width = nCols
val height = nRows
fun widthR m = Real.fromInt \> nRows m
fun heightR m = Real.fromInt \> nCols m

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
  let fun r i = Array2.row (canvas, i)
      val rows = List.tabulate(height canvas, r)
      val header = ["P3",
                    (i2s \> width canvas)
                    ^ " " ^ (i2s \> height canvas),
                    "255"]
      fun rowToS v =
        v2l v
        >| map colorToPPM
        >| chunksOf 5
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
  in closeOut out end
