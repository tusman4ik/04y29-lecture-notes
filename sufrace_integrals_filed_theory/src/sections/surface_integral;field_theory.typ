#import "../template.typ": *

#section(level: 1, "Некоторая база 1 курса аналитической геометрии")

- Поверхности в $RR^3$ являются множеством точек, координаты которых удовлетворяют *явному, неявному или параметрическому способам задания:*

$ F(x,y,z) = 0 - "неявный способ задания" $

$ z = f(x,y) - "явный способ задания" $

$ cases(x = x(u,v), y = y(u,v), z = z(u,v)), (u,v) in D subset.eq RR^2 - "параметричесий способ задания" $

#warning(title: "Переход от явного способа к неявному")[


$ F(x,y,z) = z - f(x,y) = 0  $

]

#warning(title: "Переход от явного к параметрическому")[

$ cases(x = u, y = v, z = f(u,v)), (u,v) in D - "проекция поверхности на Oxy" $

]


- *По аналогии с одомерным случаем*, функция $f: RR^3 -> RR$ дифференцируема в точке $a = (x_0,y_0,z_0)$, если для смещения $h = (h_x, h_y, h_z)$ верно

#theorem(title: "Определение дифференцируемости ФНП в " + $RR^3$)[

$ exists A, B, C in RR: f(a + h) = f(a) + A h_x + B h_y + C h_z + o(norm(h)) $

$ norm(h) = sqrt((h,h)) = sqrt(h_x^2 + h_y^2 + h_z^2) $

#h(2em) Главную, линейную часть приращения называют *дифференциалом ФНП*

$ d f_a (h) = A h_x + B h_y + C h_z $

]

#warning(title: "Коэффициенты  в определение - частные производные")[

$ A = (partial f)/(partial x) (a) = f^' _x ( a) " " B = (partial f)/(partial y) (a) = f^' _(y) ( a) " " C = (partial f)/(partial z) (a) = f^' _(z) (a)  $
]

$ h = (t,0,0) => f(a+h) - f(a) = f(x_0 + t, y_0, z_0) - f(x_0,y_0,z_0) = \ = A t + o(abs(t))  $


$ f^' _(x) ( a) =^("def")  lim_(t->0) (f(x_0+t,y_0,z_0) - f(x_0,y_0,z_0))/t = lim_(t->0) A + (o(abs(t)))/t = A $

$ "Аналогично B и C" $

- 
#theorem(title: "Градиент скалярной функции в " + $RR^3$)[

#h(2em) Градиентом от скалярной функции в точке $a$ является *вектор её частных производных* в этой точке

$ overline(g r a d f (a)) = (f^'_ x (a), f^' _y (a), f^' _z (a)) = f^' _x (a) overline(i) + f^' _y (a) overline(j) + f^' _z (a) overline(k) $

]

#warning(title: "Смысл определения")[

#h(2em) Координаты градиента --- ровно те *коэффициенты, на которые мы умножаем координаты смещения в дифференциале*

$ d f_a (h) = f^' _x (a) h_x + f^' _y (a) h_y + f^' _(z) (a) h_z = chevron.l overline(g r a d f(a)), overline(h) chevron.r $

#h(2em) Один вектор $overline(g r a d f(a))$ позволяет вычислить линейную часть приращения для любого вектора смещения $overline(h)$

]

- 

#theorem(title: "Производная по направлению")[

#h(2em) Пусть задано направление $overline(l) = t dot overline(e_l)$, где $t > 0$ и $overline(e_l)$ - орт направления ($abs(overline(e_l)) = 1$). Тогда *производная по напралвению является пределом*

$ (partial f)/(partial l) (a) =^("def") lim_(t->0) (f(a + t e_l)- f(a))/(t) $

]

#h(2em) Если $f$ дифференцируема в $a$, то

$ f(a + t e_l) - f(a) = d f_a (t e_l) + o(norm(t e_l)) = chevron.l overline(g r a d f(a)) , t dot overline(e_l) chevron.r + o(t) = \ = t dot chevron.l overline(g r a d f(a)), overline(e_l) chevron.r + o(t) $

$ (partial f)/(partial l) (a) =^("def") lim_(t -> 0) chevron.l overline(g r a d f(a)), overline(e_l) chevron.r + o(t)/t = chevron.l overline(g r a d f(a)), overline(e_l)  chevron.r $

#warning(title: "Связь градиента и производной по направлению")[

$ (partial f)/(partial l) (a) = chevron.l overline(g r a d f(a)), overline(e_l)  chevron.r = abs(g r a d f(a)) cos phi $

$ phi - "угол между градиентом и направлением" $

]

#note(title: "Следствие")[

#h(2em) Максимум производная по направлению достигает при $phi = 0 <=>$ градиент в точке направлен в *сторону наискорейшего роста ФНП*, а его длина равна *максимальной скорости роста*

]

- *Cвязь градиента и касательной плоскости*

#theorem(title: none)[

#h(2em) Градиент функции $F(x,y,z)$ в точке $a = (x_0,y_0,z_0)$, которая *задаёт поверхность уровнем $F(x,y,z) = C$*, является _одним из векторов нормали_ к касательной плоскости в этой точке

]
#definition(title: none)[

#h(2em)*Касательная плоскость* в точке $a$ --- плоскость, содержащая касательные ко всем кривым поверхности, проходящим через заданную точку $a$]

Доказательство:

1. Берём *произвольную кривую $r(t) = (x(t),y(t),z(t))$* на поверхности $F(x,y,z) = C$, которая проходит через точку $a = (x_0,y_0,z_0)$ при $t = 0$


$ r(0) = (x(0),y(0),z(0)) = (x_0,y_0,z_0) = a $

$ F(r(0)) = C <=> F(a) = C $


2. Для $t != 0$ $r(t) = (x(t), y(t), z(t))$ также принадлежит поверхности уровня $F(x,y,z) = C$, значит 

$ F(r(t)) = C $
 
Воспользуемся определением дифференцируемости функции $F(x,y,z)$, задаующей гладкую поверхность, в точке $a$


$ F(r(t)) - F(a) = C - C  = 0 $

$ F(r(t)) - F(a) = chevron.l g r a d F(a), r(t) - a chevron.r + o(norm(r(t) - a)) = 0, | : t != 0 $

$ chevron.l g r a d F(a), (r(t) - a)/t chevron.r + o(norm(r(t) - a))/t = 0 $


3. Устремим $t -> 0$ в предельном переходе. Тогда определим понятие *касательного вектора* для заданой кривой $r(t)$ и точки $a$, который направлен вдоль касательной *(то есть принадлежит касательной плоскости)*

$ (r(t) - a)/t = ((x(t) - x_0)/t, (y(t) - y_0)/t, (z(t) - z_0)/t) ->^(t->0) (x^' (0), y^' (0), z^' (0)) =^("def") r^' (0) $

$ lim_(t->0) o(norm(r(t) - a))/t = lim_(t->0) o(norm(r(t)-a))/(norm(r(t) -a)) dot norm(r(t) - a)/t = 0 dot norm(r^' (0)) = 0 $

#figure(image("../assets/grad_normal.png"))

#note(title: "Вывод")[

#h(2em) Для произвольной кривой $r(t)$ такой, что $r(0) = a$ и $F(r(t)) = C$:

$ chevron.l g r a d F(a), r^' (0) chevron.r = 0 <=> g r a d F(a) perp r^' (0) $


#h(2em) Так как это верно для любого касательного направления $r(t)$, то по определению перепендикулярности вектора плоскости $g r a d F(a)$ — *нормаль касательной плоскости*

]

#align(right)[Ч.Т.Д.]

- Следствием является *каноническая формула касательной плоскости* в точке $a = (x_0,y_0,z_0)$

#v(1em)

$ bold(F(x,y,z) = C): F^'_x (a) dot (x-x_0) + F^' _y (a) dot (y- y_0) + F^' _z (a) dot (z-z_0) = 0  $

$  bold(z = f(x,y)) : f^' _x (a) dot (x-x_0) + f^' _y (a)dot (y-y_0) = (z-z_0)  $

#separating_line


#section(level: 1, "Гладкость поверхности")

#theorem(title: "Гладкость")[

#h(2em) Поверхность в $RR^3$ называется *гладкой* (класс $C^1$), если вблизи каждой точки *можно выразить одну из координат как функцию двух других* (например, $z = f(x,y), x = g(y,z) "или" y = h(x,z)$) c непрерывными частными производными

]

#warning(title: "Геометрический смысл")[

#h(2em) В каждой точке есть касательная плоскость, и её наклон меняется непрерывно при движении по поверхности $<=>$ 

]

- Для неявного задания $F(x,y,z) = 0$ поверхность гладкая, если 

$ cases(g r a d F != 0 "в каждой точке поверхности", F in C^(1) - "непрерывно дифференцируема ") $  $ cases(((partial F)/(partial x))^2 + ((partial F)/(partial y))^2 + ((partial F)/(partial z))^2 > 0, F^' _x "," F^' _y "," F^' _z - "существуют и непрерывны") $

- Для параметрического задания $cases(x = x(u,v), y = y(u,v), z = z(u,v)), (u,v) in D subset.eq RR^2$ поверхность гладкая, если

$ cases(x(u,v) "," y(u,v) "," z(u,v) in C^(1), mat(delim: "|", x^' _u, x^' _v; y^' _u , y^' _v)^2 + mat(delim: "|", y^' _u , y^' _v; z^' _u, z^' _v)^2 + mat(delim: "|", z^' _u, z^' _v; x^' _u, x^' _v)^2 > 0) $

#theorem(title: "Кусочная гладкость")[

#h(2em)Поверхность в $RR^3$ является *кусочно гладкой*, если состоит из *конечного числа гладких кусков*, которые *стыкуются по кусочно гладким границам без самопересечений*

]

Пример кусочно гладкой поверхности является $z = abs(x)$: вдоль *линии сгиба* (тут она гладкая) $x = 0, z = 0, y = t$ *не существует однозначной касательной плоскости* 

#figure(image("../assets/piecewise-smooth.png"))

#separating_line

#section(level: 1, "Ориентация поверхности")
 
#warning(title: "Интересный факт")[

#h(2em) В каждой точке гладкой поверхности есть *два противоположных направления единичной нормали*  $=>$ "выбрать сторону поверхности" значит выбрать одно из этих направлений  в каждой точке так, чтобы *нормаль менялась непрерывно при движении по поверхности*

#figure(image("../assets/norm.png", width: 50%))

]

#theorem(title: "Двусторонняя/Односторонняя")[

#h(2em)Гладкая поверхность называется *двусторонней*, если такой выбор допускается. После выбора одной из сторон поверхность становится *ориентированной*

#h(2em)*Односторонняя (неориентируемая) поверхность* имеет замкнутый путь, вдоль которого непрерывно выбранная нормаль возвращается в исходную точку с противоположным направлением.

]

Пример односторонней неориентируемой поверхности - *лента Мёбиуса:*

#figure(image("../assets/mebius.png", width: 50%))


#note(title: "Замечание")[

#h(2em) Если поверхность задана неявно $F(x,y,z) = 0$, то можно согласовано ориентировать поверхность *согласно градиенту* --- в каждой точке он _является одним из векторов нормали_

$ overline(n) (M) = (g r a d F (M))/(norm(g r a d F(M))) - "орт нормали в точке M" $

$ overline(n) (M) = ((F^' _x (M))/(norm(g r a d F(M))), (F^' _y (M))/(norm(g r a d F (M))), (F^' _z (M))/(norm(g r a d F(M)))) $

$ norm(g r a d F(M)) = sqrt((F^' _x (M))^2 + (F^' _y (M))^2 + (F^' _z (M))^2) $


- Не забываем, что коориднаты орта вектора это его * направляющие косинусы*

$ overline(n) (M) = (cos alpha, cos beta, cos gamma) $

]


#separating_line

#section(level: 1, "Поверхностные интегралы 1 рода")

#theorem(title: "Определение")[

#h(2em) Задана некоторая *гладкая ограниченная поверхность* $sigma$ в $RR^3$, и в каждой точке поверхности определена *скалярная функция* $f(x,y,z)$

1. *Разбиение поверхности на участки:*

- Рассмотрим разбиение поверхности $sigma$ на участки с непересекающимися внутренностями.

$ P = {sigma_i}_(i=1)^(n) and i != j => sigma_i inter sigma_j = "граница" $


- Каждый участок $sigma_i$ имеет площадь $triangle sigma_i$ — *частный случай меры $abs(sigma_i)$*

- Каждый участок имеет диаметр $d(sigma_i) = sup_(x,y in sigma_i) rho(x,y)$

$ lambda = max_(1 <= i <= n) d (sigma_i) - "диаметр разибения" $

2. *Оснащение/разметка участков:*

- На каждом участке произвольно выбираем точки $M = {M_i}_(i=1)^(n), M_i (x_i,y_i,z_i)$ и вычисляем в ней значение скалярной функции

$ f(M_i) = f(x_i, y_i, z_i) $

#figure(image("../assets/1_type.png"))

3. *Cоставляем интегральную/Риманову сумму:*

$  sum_(i=1)^(n) f(M_i) dot abs(sigma_i) = sum_(i=1)^(n) f(x_i,y_i,z_i) dot triangle sigma_i  $

4. Если при стремлении диаметра разбиения к нулю интегральная сумма сходится к одному и тому же пределу $I$ независимо от разбиения и выбора точек, то число $I$ называется *поверхностным интегралом 1-го рода*

$ I = attach(limits(integral.double), b: sigma) f(x,y,z) dif sigma = lim_(n->infinity, lambda -> 0) sum_(i=1)^(n) f(M_i) dot triangle sigma_i  $


]

#warning(title: "Основной случай функции")[

#h(2em) В большинстве случаев $f(x,y,z)$ является непрерывной функцией, а значит *поверхностный интеграл 1 рода от этой функции существует для любой кусочно гладкой поверхности*

]

#warning(title: "Независимость от ориентации поверхности")[

#h(2em) Очевидно, что в определении никак не фигуриет ориентация поверхности (выбора направления единичной нормали) $=>$ *значение поверхностного интеграла 1 рода не зависит от выбора стороны поверхности*

]



#h(2em) В силу идентичности определения поверхностного интеграла и криволинейного интеграла 1 родов *их свойства аналогичны:*

#v(1em)

0. *Нахождение площади поверхности:*

$ intlim(integral.double, b: sigma) dif sigma =^("Def") S_(sigma) - "площадь поверхности в общем виде"  $

1. *Линейность:*

$ intlim(integral.double, b: sigma) (alpha f + beta g) dif sigma = alpha intlim(integral.double , b: sigma) f dif sigma + beta intlim(integral.double, b: sigma) g dif sigma $

2. *Аддитивность:* если поверхности $sigma_1$ и $sigma_2$ не имеют общих внутренних точек, то

$ intlim(integral.double, b: sigma_1 union sigma_2) f dif sigma = intlim(integral.double, b: sigma_1 ) f dif sigma + intlim(integral.double, b: sigma_2) f dif sigma $

3. *Монотонность:*

$ f >= g "на всей" sigma => intlim(integral.double, b: sigma ) f dif sigma >= intlim(integral.double, b: sigma ) g dif sigma $

$ f >= 0 "на всей" sigma => intlim(integral.double, b: sigma ) f dif sigma >= 0 $

4. *Ограниченность и теорема о среднем:*

$ forall P in sigma: m <= f(M) <= M => m S_(sigma) <= intlim(integral.double, b: sigma) f dif sigma <= M S_(sigma) $

$ exists P_(0) in sigma: intlim(integral.double, b: sigma) f dif sigma = f(P_0) dot S_(sigma)  $

#separating_line

#section(level: 1, "Cпособы вычисления поверхностного интеграла 1 рода")

- Для неявного способа задания $F(x,y,z) = 0$, если не получается выразить явно одну переменную как функцию от двух других, то *всё плохо*: в такие дебри мы уходить не будем $=>$ *стараемся разбивать поверхности на гладкие участки так, чтобы можно было явно выразить одну переменную через две другие и использовать аддитивность по поверхностям*

#v(1em)

- Допустим что это возможно. Например, мы смогли явно выразить $F(x,y,g(x,y)) = 0$. Тогда при условии, что *каждой точке $(x,y)$* проекции $D_(x y)$ гладкой поверхности $sigma$ на $O x y$ *соответствует ровно одна точка $M(x,y,g(x,y))$*, можно воспользоваться приближением малого участка площади касательной плоскостью

#theorem(title: "Следствие теоремы о проекции плоскости")[

#h(2em) В приближении мы *отождествялем малый участок площади $dif sigma$ и участок касательной плоскости*. Тогда получаются следующие равенства:

#figure(image("../assets/projection.png", width: 70%))

- Для поверхности выбрана сторона (поверхность ориентирована), тогда $overline(n)(M)$ --- *соответствующий орт нормали*

$ overline(n)(M) = (cos alpha, cos beta, cos gamma) - "направляющие косинусы" $

$ alpha = angle(overline(n), overline(i)) " " beta = angle(overline(n), overline(j)) " " gamma = angle(overline(n), overline(k))  $

- Воспользуемся теоремой о ортогональной проекции для участка площади $dif sigma$:

$ S_("проекции") = dif sigma dot abs(cos gamma)  $

$ S_("проекции") = dif x dif y $

P.S. модуль возникает, потому что $gamma$ может быть $>90^degree$

]

#warning(title: "ВАЖНЕЙШИЕ РАВЕНТСВА ПРИ ПРОЕКЦИИ")[

$ dif sigma dot abs(cos gamma) = dif x dif y $

$ dif sigma dot abs(cos beta) = dif x dif z $

$ dif sigma dot abs(cos alpha) = dif y dif z $

]

#h(2em) Отсюда *сводим поверхностный интеграл к двойному через проекцию*:

#warning(title: none)[

$ intlim(integral.double, b: sigma) f(x,y,z) dif sigma = intlim(integral.double, b: D_(x y)) [1/(abs(cos gamma)) dot  f(x,y,z)]_(z = g(x,y)) dif x dif y $

$ intlim(integral.double, b: sigma) f(x,y,z) dif sigma = intlim(integral.double, b: D_(x z)) [1/(abs(cos beta)) dot  f(x,y,z)]_(y = g(x,z)) dif x dif z $

$ intlim(integral.double, b: sigma) f(x,y,z) dif sigma = intlim(integral.double, b: D_(y z)) [1/(abs(cos alpha)) dot  f(x,y,z)]_(x = g(y,z)) dif y dif z $]

Причём, *если мы берём в качестве нормали градиент*, то
$ cos gamma = (F^' _z) / (sqrt((F^' _x )^2 + (F^' _y )^2 + (F^' _z)^2)) => 1/(abs(cos gamma)) = sqrt((F^' _x )^2 + (F^' _y )^2 + (F^' _z)^2)/abs(F^' _ z) $

$ intlim(integral.double, b: sigma) f(x,y,z) dif sigma = intlim(integral.double, b: D_(x y)) [f(x,y,z) dot sqrt((F^' _x )^2 + (F^' _y )^2 + (F^' _z)^2)/abs(F^' _ z)]_(z = g(x,y)) dif x dif y $

- *Явное задание $z = g(x,y)$ над $D_(x y)$ можно свести к неявному способу:*

$ F(x,y,z) = z - g(x,y) = 0 $

$ F^'_x = -g^'_x " " F^' _y = -g^' _y " " F^' _z = 1  $

#warning(title: none)[

$ intlim(integral.double, b: sigma) f(x,y,z) dif sigma = intlim(integral.double, b: D_(x y)) f(x,y,g(x,y)) dot sqrt(1 + (g^' _x)^2 + (g^' _y)^2) dif x dif y  $

]

#line(length: 100%)
 
*Простой пример:* С помощью поверхностного интеграла найти площадь фрагмента плоскости $x + 2 y + 3 z = 6$, расположенного в 1 октанте.

#figure(image("../assets/example_1.png", width: 50%))

Уравнение плоскости в отрезках и связь $z = g(x,y)$:

$ x/6 + y/3 + z/2 = 1 "и" z = g(x,y) =  2 - x/3 - 2/3 y $

Найдём площадь поверхности фрагмента:

$ S = intlim(integral.double, b: sigma) dif sigma =^("проекция на Oxy") intlim(integral.double, b: D_(x y)) sqrt(1 + (-1/3)^2 + (-2/3)^2) dif x dif y = sqrt(14)/3 intlim(integral.double, b: D_(x y)) dif x dif y  $

Область проекции тривиальна:

$ z = 0 => x + 2 y = 6 => x = 2(3-y) $

#figure(image("../assets/example_1.1.png"))

$ S = sqrt(14)/3 integral_(0)^(3) dif y integral_(x = 0)^(x = 2(3-y)) dif x = (2 dot sqrt(14))/3 integral_(0)^(3) (3 - y) dif y =  (2 dot sqrt(14))/3 dot (9 - 9/2) = \ = 3 sqrt(14)  $

*Ответ:* $3 sqrt(14)$. Причём никто не запрещал проецировать на $O x z$ или $O y z$, ответы бы сошлись

#line(length: 100%)

- Параметрическое задание поверхности $cases(x = x(u,v), y = y(u,v), z = z(u,v)), (u,v) in D$, причём эти функции непрерывно дифференцируемы в $D$, то

#warning(title: none)[

$ intlim(integral.double, b: sigma) f(x,y,z) dif sigma = intlim(integral.double, b: D) f(x(u,v),y(u,v),z(u,v)) dot sqrt(E H - F^2) dif u dif v $

$ E = (x^' _u)^2 + (y^' _u)^2 + (z^' _u)^2 $

$ H = (x^' _v)^2 + (y^' _v)^2 + (z^' _v)^2 $

$ F = x^' _u dot x^' _v + y^' _u dot y^' _v + z^' _u dot z^' _v $

]

#theorem(title: "Откуда берётся формула")[

- Параметризация $cases(x = x(u,v), y = y(u,v), z = z(u,v)), (u,v) in D$ *равносильна параметризации радиус-вектором $overline(r)(u,v)$*, конец которого задаёт точку поверхности $M = (x(u,v), y(u,v), z(u,v))$

#v(1em)

- Зафиксируем параметры $(u_0,v_0) in D$ и найдём соответствующую точку $M = r(u_0,v_0)$. Зададим малые приращения в плоскости параметров и найдём *касательные векторы* в этой точке:

$ r_u (u_0, v_0) =  lim_(t->0) (r(u_0 + t, v_0) - r(u_0, v_0))/t $

$ r_v (u_0, v_0) = lim_(t->0) (r(u_0, v_0 + t) - r(u_0,v_0))/t $


#figure(image("../assets/param_explain.png"))

P.S. фактически, коориданты этих векторов это cоответствующие частные производные дифференцируемых ФНП $x(u,v), y(u,v)$ и $z(u,v)$ 

$ r_u (u_0, v_0) = (x^' _u (u_0,v_0), y^' _u (u_0,v_0), z^' _u (u_0,v_0) ) $

$ r_v (u_0, v_0) = (x^' _v (u_0,v_0), y^' _v (u_0,v_0), z^' _v (u_0,z_0)) $

- В *приближении касательной плоскостью* участок поверхности $triangle sigma$ становится параллелограммом c *векторами-сторонами* $r_u triangle u$ и $r_v triangle v$ $=>$ используем *геометрический смысл векторного произведения* --- длина полученного вектора есть площадь параллелограмма, то есть нашего участка

$ triangle sigma approx norm(r_u  triangle u times r_v triangle v) = norm(r_u  times r_v ) triangle u triangle v $

$ r_(u) times r_v = mat(delim: "|", i, j, k; x^' _u, y^' _v, z^' _u; x^' _v, y^' _v, z^' _v) = mat(delim: "|", y_u^', z^'_u; y^' _v, z^' _v) i + mat(delim: "|", z^' _u, x^' _u; z^' _v, x^' _v) j + mat(delim: "|", x^' _u, y^' _u; x^' _v, y^' _v) k  $

$ norm(r_u times r_v) = sqrt((y^'_u z^' _v - y^' _v z^' _u)^2 + (z^' _u x^' _v - x^'_u z^'_v)^2 + (x^' _u y^' _v - x^' _v y^'_u)^2) $

- Можно легко убедиться руками, что при раскрытии $sqrt(E H  -F^2)$ получается то же самое, или посмотреть на выкладки ниже

$ dif sigma = norm(r_u times r_v) dif u dif v = sqrt(E H - F^2) dif u dif v $

$ E = norm(r_u)^2, H = norm(r_v)^2, F = (r_u, r_v) $

$ norm(r_u times r_v) = norm(r_u) dot norm(r_v) dot sin angle r_u, r_v = \ =  sqrt(norm(r_u)^2 dot norm(r_v)^2 - (norm(r_u) dot norm(r_v) cos angle (r_u, r_v))^2) = \ = sqrt(norm(r_u)^2 dot norm(r_v)^2 - (r_u, r_v)^2) = sqrt(E H - F^2)  $

]


*Пример:* вычислить поверхностный интеграл первого рода

$ intlim(integral.double, b: sigma) (x^2 + y^2) dif sigma $

где $sigma$ --- сфера $x^2 + y^2 + z^2 = R^2$

- В силу симметрии относительно координатных плоскостей поверхности $sigma$ и подынтегральной функции вычислим в первом октанте ($x >= 0, y>=0, z>=0$), а результат умножим на $8$

$ intlim(integral.double, b: sigma) (x^2 + y^2) dif sigma = 8 dot intlim(integral.double, b: sigma_1) (x^2 + y^2) dif sigma "где" sigma_1 - "участок в первом октантке" $

#figure(image("../assets/example_2.png", width: 70%))


- Используем *сферические коориднаты* для параметризации поверхности сферы в первом октанте

$ cases(x = R sin theta cos phi, y = R sin theta sin phi, z = R cos theta), 0 <= phi <= pi/2, 0 <= theta <= pi/2 , (phi, theta) in D = [0;pi/2]^2 $

$ intlim(integral.double, b: sigma_1) (x^2 + y^2) dif sigma = intlim(integral.double, b: D) R^2 sin^2 theta dot sqrt(E H - F^2) dif phi dif theta $

$ E = (x^' _phi)^2 + (y^' _phi)^2 + (z^' _phi)^2 = R^2 sin^2 theta sin^2 phi + R^2 sin^2 theta cos^2 phi + 0 = R^2 sin^2 theta $

$ H = (x^' _theta)^2 + (y^' _theta)^2 + (z^' _theta)^2 = R^2 cos^2 theta cos^2 phi + R^2 cos^2 theta sin^2 phi + R^2 sin^2 theta = R^2 $

$ F = x^' _phi dot x^' _theta + y^' _phi dot y^' _theta + z^' _phi dot z^' _theta = \ = - R^2 sin theta cos theta sin phi cos phi + R^2 sin theta cos theta sin phi cos phi + 0 = 0  $

$ intlim(integral.double, b: D) R^2 sin^2 theta dot R^2 sin theta dif phi dif theta = R^4 intlim(integral.double, b: D) sin^3 theta dif phi dif theta = R^4 integral_(0)^(pi/2) dif phi integral_(0)^(pi/2) sin^3 theta dif theta = \ = R^4 dot integral_(0)^(pi/2) dif phi dot integral_(0)^(pi/2) (cos^2 theta - 1) dif (cos theta) = (pi R^4)/2 dot [(cos^3 theta)/3 |^(pi/2)_0 - cos theta|^(pi/2)_(0)] = \ = (pi R^4)/2 dot [-1/3 + 1] = (2 pi R^4)/6   $

$ intlim(integral.double, b: sigma) (x^2 + y^2) dif sigma = 8 dot (2pi R^4)/6 = 8/3 pi R^4 $

*Ответ:* $8/3 pi R^4$

#separating_line

#section(level: 1, "Поверхностные интегралы 2 рода")

#theorem(title: "Определение")[

#h(2em) Задана некоторая *гладкая ограниченная поверхность *$sigma$ в $RR^3$, но теперь в каждой точке поверхности определена уже векторная функция $overline(A)(x,y,z)$, а сама поверхность *двусторонняя*. 

$ overline(A) (x,y,z) = P(x,y,z) overline(i) + Q(x,y,z) overline(j) + R(x,y,z) overline(k) = P overline(i) + Q overline(j) + R overline(k) $

$ "или же эквивалентное обозначение" $

$ overline(A) (x,y,z) = A_x overline(i) + A_y overline(j) + A_z overline(k) $

P.S. фактически, нам в такой форме задают проекции 

1. *Ориентируем поверхность* (или это уже сделано за нас по заданию): 

- определяем *положительную сторону* $sigma_+$ и *отрицательную сторону* $sigma_-$. 

- Для положительной стороны $sigma_+$ в каждой точке $M(x,y,z)$поверхности определяется *единичный вектор нормали* $overline(n)(M) = (cos alpha, cos beta, cos gamma), norm(n(M)) = 1$

- Если ориентация явно не задана, можно ориентировать поверхность _по нормированному градиенту_

#v(2em)

2. *Разбиение и оснащение* происходят абсолютно также

#figure(image("../assets/surface_integral_2.png"))


#h(2em)*Разница в подынтегральной функции:* находим проекции векторной функции на выбранную нормаль с учётом знака и умножаем на площадь участка

$ I = intlim(integral.double, b: sigma_+) (overline(A), overline(n)) dif sigma = lim_(n->infinity, lambda -> 0) sum_(i=1)^(n) (overline(A)(M_i), overline(n) (M_i)) triangle sigma_i $


]

#warning(title: "Минутка физики")[

#h(2em) Поверхностный интеграл 2 рода через поверхность $sigma$ (не обязательно замкнутую) называется *потоком векторного поля $overline(A)$* через эту поверхность

]

#h(2em) Уникальное свойство поверхностного интеграла 2 рода — *При изменении ориентации поверхности поверхностный интеграл меняет знак*

$ intlim(integral.double, b: sigma_-) (overline(A), overline(n)) dif sigma = intlim(integral.double, b: sigma_+) (overline(A), -overline(n)) dif sigma = - intlim(integral.double, b: sigma_+) (overline(A), overline(n)) dif sigma $

#separating_line

#section(level: 1, "Cпособы вычисления поверхностного интеграла 2 рода")

1. *Общая формула через проекции на три плоскости:*

#h(2em) Распишем скалярное произведение, учитывая направляющие косинусы:

$ I =  intlim(integral.double, b: sigma_+) (P cos alpha + Q cos beta + R cos gamma) dif sigma = intlim(integral.double, b: sigma_+) P cos alpha dif sigma + intlim(integral.double, b: sigma_+) Q cos beta dif sigma + \ + intlim(integral.double, b: sigma_+) R cos gamma dif sigma $

#h(2em) Спроецируем соответствующие интегралы на $O y z$, $O x z$ и $O x y$, используя равенства с направляющими косинусами:

$ dif sigma abs(cos gamma) = dif x dif y => dif sigma cos gamma = s g n(cos gamma) dif x dif y \ dif sigma abs(cos beta) = dif x dif z => dif sigma cos beta = s g n(cos beta) dif x dif z \ dif sigma abs(cos alpha) = dif y dif z => dif sigma cos alpha = s g n (cos alpha) dif y dif z $

#h(2em) Если соответствующие проекции являются множествами $D_(y z), D_(x z)$ и $D_(x y)$, *причём каждой паре переменных соответствует единственное значение оставшейся переменной* (то есть удалось явно выделить $x = x(y,z), y = y(x,z)$ и $z = z(x,y)$), получается* формула через три проекции и двойные интегралы:*


#theorem(title: none)[

$ I = intlim(integral.double, b: D_(y z)) P(x(y,z), y,z) dot s g n(cos alpha) dif y dif z + \ +  intlim(integral.double, b: D_(x z)) Q(x,y(x,z), z) dot  s g n (cos beta) dif x dif z + \  +  intlim(integral.double, b: D_(x y)) R(x,y, z(x,y)) dot  s g n(cos gamma) dif x dif y  $

]

P.S. если поверхность параллельна какой-то оси, то соответствующий интеграл равен нулю

#warning(title: "Почему в формуле стоит sgn")[

#h(2em) Во многих ресурсах (Mathprofi, условия задач в Демидовиче, Википедия т.д.) вы могли видеть *стандартную запись:*

$ intlim(integral.double, b: sigma) P dif y dif z + Q dif x dif z + R dif x dif y   $

- Тут $dif x dif y$ обозначают *элемент площади проекций со знаком*, при вычислении знак выписывают явно. Например, на Mathprofi буквально записано правило, которое *эквивалентно записи с $s g n $ направляющего косинуса*:

#figure(image("../assets/sgn.png"))

- Ситуация, когда *в качестве положительной стороны выбрана нижняя сторона* ($cos gamma < 0$, орт нормали противоположен $O z$) достаточно часты, поэтому выбирайте удобный вам способ для запоминания 

]

#line(length: 100%)

*Пример:* Вычислить интеграл $ intlim(integral.double, b: sigma) (x+z) dif y dif z + (x + 3y) dif x dif z + y dif x dif y $

где $sigma$ — верхняя сторона плоскости $x + 2 y + z = 2$ в первом октанте

- Нарисуем чертёж, используя уравнение плоскости в отрезках:

$ x/2 + y/1 + z/2 = 1 => overline(n_0) = ((1/2, 1,1/2))/(sqrt((1/2)^2 + 1^2 + (1/2)^2)) - "орт нормали для верхней стороны" $


#figure(image("../assets/example_2.1.png"))

#h(2em)* Из рисунка и положительных координат орта норамли видно, что проблем со знаками не будет*

$ intlim(integral.double, b: sigma) (x+z) dif y dif z + (x + 3y) dif x dif z + y dif x dif y =^(x+2y + z = 2) intlim(integral.double, b: D_(y z)) (2-2y-z + z) dif y dif z + \ + intlim(integral.double, b: D_(x z)) (x + 3/2 (2-x-z)) dif x dif z + intlim(integral.double, b: D_(x y)) y dif x dif y $


- Проекция на $O y z$: $x = 0 => z = 2(1-y)$

#figure(image("../assets/я устал босс.png"))


$ 2 intlim(integral.double, b: D_(y z)) (1-y) dif y dif z = 2 dot integral_(0)^(1) dif y integral_(0)^(2(1-y)) (1-y) dif z = 4 dot integral_(0)^(1) (1-y)^2 dif y = \ = - 4/3 (1-y)^3 |^(1)_(0) =4/3  $

- Проекция на $O x z$: $y = 0 => z = 2 - x$

#figure(image("../assets/я гуль.png"))

$ intlim(integral.double, b: D_(x z)) (3 - x/2 - (3z)/2 ) dif x dif z = integral_(0)^(2) dif x integral_(0)^(2-x) (3-x/2-(3z)/2) dif z = \ = integral_(0)^2 (3z - (x z)/2 - (3 z^2)/4)|^(2-x)_(0) dif x = integral_(0)^(2) (6 - 3x -x +x^2/2 - 3 + 3x - (3x^2)/4) dif x = \ = integral_(0)^(2) (3 - x - (x^2)/4) dif x = [3x - x^2/2 - (x^3)/12 ]|^(2)_(0) = 6 - 2 -  2/3 = 10/3 $

- Проекция на $O x y$: $z = 0 => x = 2(1-y)$

#figure(image("../assets/ластовая.png"))

$ intlim(integral.double, b: D_(x y)) y dif x dif y = integral_(0)^(1) dif y integral_(0)^(2(1-y)) y dif x = 2 integral_(0)^(1) y(1-y) dif y = 2[y^2/2 - y^3/3] |^(1)_(0) = \ = 2[1/2 -1/3] = 1/3  $

- Итого, 

$ intlim(integral.double, b: sigma) (x+z) dif y dif z + (x + 3y) dif x dif z + y dif x dif y = 4/3 + 10/3 + 1/3 = 5 $

P.S. попросили найти по нижней стороне $=>$ получилось бы $-5$

#line(length: 100%)

2. *Явно вычислить функцию скалярного произведения:*

- Если поверхность задана неявно, или не получается явно выразить все три переменные через две оставшиеся, подойдёт этот способ $=>$ *однако хотя бы одну переменную через две оставшиеся выразить придётся*:
 
- Пусть например мы нашли $z = f(x,y) => F(x,y,z) = z - f(x,y)$, *тогда мы спокойно находим градиент* $ nabla F = (-f^' _x, -f^' _y, 1)  $

- Орт нормали для положительной стороны либо сонаправлен с градиентом, либо противоположно направлен, *важно учесть правильный знак*:

$ overline(n) (x,y,z)  = plus.minus ((-f^' _x)/sqrt(1 + (f^' _x)^2 + (f^' _y)^2),(-f^' _y)/sqrt(1 + (f^' _x)^2 + (f^' _y)^2), (1)/sqrt(1 + (f^' _x)^2 + (f^' _y)^2)) $

- *Явно вычисляем скалярное произведение, подставляем $z=f(x,y)$* и решаем поверхностный интеграл 1 рода.

$ intlim(integral.double, b: sigma) plus.minus [(- P f^' _x)/sqrt(1 + (f^' _x)^2 + (f^' _y)^2) + (-Q f^' _y)/(sqrt(1 + (f^' _x)^2 + (f^' _y)^2)) + R/(sqrt(1 + (f^' _x)^2 + (f^' _y)^2))]_(z = f(x,y)) dif sigma $

#h(2em) Когда переходим к проекции на $O x y$ при решении поверхностного интеграла 1 рода, происходит замена $ dif sigma = sqrt(1 + (f^' _x)^2  +(f^' _y)^2) dif x dif y $

- Финально, для проекции на $O x y$ выглядит так:

#warning(title: none)[

$ intlim(integral.double, b: sigma_+) (overline(A), overline(n)) dif sigma = plus.minus intlim(integral.double, b: D_(x y))[-P f^' _ x - Q f^' _y + R]_(z = f(x,y)) dif x dif y $

$ + "для нормали вверх, - для нормали вниз" $

]

#line(length: 100%)

3. *Способ с параметризацией из Демидовича:* оно вам нужно?



#section(level: 1, "Cкалярные и векторные поля")

#theorem(title: "Скучные определения")[

#h(2em) *Скалярное поле* на конечномерном пространстве $V$ --- скалярная функция $u(x_1,x_2, dots, x_n)$, ставящая каждой точке $M(x_1,x_2, dots, x_n)$ из некоторой области этого пространства _(области определения)_ определённый скаляр _(действительное или комплексное число)_

- В задачах почти всегда работаем в $RR^2$ или $RR^3$, поэтому

$ u(x,y,z) "или" u(x,y) $

#v(1em)


- Графическое представление: скалярные поля в $RR^2$ представляются *линиями уровней* $u(x,y) = C$, в $RR^3$ --- *поверхностями уровня* $u(x,y,z) = C$

#figure(image("../assets/levels.png"))

#v(1em)

- *Основные характеристики скалярных полей*: линии и поверхности уровней, вектор градиента и производная по направлению (думаю достаточная информация по ним была ранее)



]

- Примеры: скалярное поле температуры, атмосферного давления, высоты, глубины и т.д.



#warning(title: "Разница между скалярным полем и ФНП")[

#h(2em) Скалярное поле обязано обладать свойством *инвариантности относительно базиса*: при смене базиса скалярное поле как функция координат изменяется так, что для той же точки пространства значение скалярной функции не меняется

$ {e_i}_(i=1)^(n) -> {e^' _(i)}_(i=1)^(n) "и" C_(e->e^') = mat((e^' _1)_e,  dots, (e^' _n)_e) - "матрица перехода" $

$ x = C_(e->e^') x^' - "связь старых координат с новыми" $

$ u_("нов") (x^') =^("def") u_("старая") (x) = u_("старая") (C_(e->e^') x^') $

*Пример:*

$ e^'_1 = 2 e_1, e^' _2 = e_2 => C_(e -> e^') = mat(2, 0; 0, 1) "и" (e^' _1, e^' _2) = (e_1, e_2) dot mat(2, 0; 0, 1)  $

$ u_("старая") (x,y) = x^2 + 2 y^2 => u_("новая") (x^', y^') = u_("старая") (mat(2, 0; 0, 1)  dot mat(x^'; y^')) \ = u_("старая") (2 x^', y^') = 4(x^')^2 + 2 (y^')^2 $

]

#theorem(title: "Скучные определения 2")[

#h(2em) *Векторное поле* на конечномерном пространстве $V$ --- отображение, которое каждой точке $M(x_1, dots, x_n)$ некоторой области исходного пространства ставит в соответствие *несвободный вектор* $overline(A)(x_1, dots, x_n) \\ overline(F) (x_1, dots, x_n) $ с началом в данной точке 

- В задачах почти всегда работает в $RR^2$ или $RR^3$, поэтому

$ A(x,y) = A_x (x,y) overline(i)  + A_y (x,y) overline(j)  $

$ A(x,y,z) = A_x (x,y,z) overline(i) + A_y (x,y,z) overline(j) + A_z (x,y,z) overline(k)  $ 

$ "или другое обозначение" $

$ F(x,y) = P(x,y) overline(i) + Q(x,y) overline(j)  $

$ F(x,y,z) = P(x,y,z) overline(i) + Q(x,y,z) overline(j) + R(x,y,z) overline(k)  $

#v(1em)

- Графическое представление: *векторные линии* (для силовых полей называются _силовыми линиями_, для полей скоростей называются _линиями тока_) --- кривые, в каждой точке которой вектор $overline(А)(x,y,z)$ направлен по касательной к этой кривой

#figure(image("../assets/физика_7.png"))

- *Оснонвые характеристики векторных полей:* векторные линии, поток и циркуляция вектора, дивергенция и ротор, линейный интеграл 

]

#warning(title: "Как находить векторные линии")[

#h(2em) Из определения векторных линий следует *коллиниарность* кастельного вектора $d r = (d x, d y, d z)$ и вектора $overline(А)(x,y,z)$ в каждой точке $M$ векторной линии 

#figure(image("../assets/vector_lines.png", width: 80%))

$ d r || overline(A)(M) <=> d r = lambda A(M) <=> cases(d x = lambda P, d y = lambda Q, d z = lambda R) $

Если все проекции ненулевые $P, Q, R != 0$, то можно упростить до вида:

$ (d x)/P = (d y)/(Q) = (d z)/(R)  $

- *Получили систему из двух дифференциальных уравнений*

]

*Простейший пример:* найти силовые линии векторного поля $overline(F) = x overline(i) + 2 z overline(k)$

- $Q = 0 =>$ используем вид через явную систему

$ cases(d x = lambda x, d y = 0, d z = lambda dot 2 z) => cases(d y = 0, (d x)/x = (d z)/(2 z)) $

- "Первый диффур вообще халява" -- Mathprofi ©

$ integral dif y = integral 0 $

$ y = C_1 - "семейство плоскостей, параллельных" O x z $

-  Второй диффур уже разделённый по переменным:

$ integral (dif z)/z = 2 integral (dif x)/x $

$ ln abs(z) = 2 ln abs(x) + C^* =^("превращаем в ln") 2 ln abs(x) +ln abs(C_2) = ln abs(C_2 x^2) $

$ z = C_2 x^2 - "семейство параболических цилиндров, параллельных" O y $

- *Искомое множество векторных линий:* в каждой плоскости $y = C_1$ нахоодится семейство парабол $z = C_2 x^2$ $ cases( y = C_1, z = C_2 x^2) "где" C_1 "и" С_2 - c o n s t $

#separating_line

#section(level: 1, "Дифференциальные операторы теории поля")

#h(2em) Для начала введём *оператор Набла (Гамильтона)* $nabla$, который уже проскакивал ранее в тексте

#theorem(title: "Оператор Набла/Гамильтона")[

#h(2em) *Векторный дифференциальный оператор*, компоненты которого есть частные производные по коориднатам

$ nabla = (partial)/(partial x) overline(i) + (partial)/(partial y) overline(j) + (partial)/(partial z) overline(k) = (partial/(partial x), (partial)/(partial y), (partial)/(partial z)) $

Оператор Набла действует по разному на скалярное и векторное поле, записанное справа от него, причём сам результат *зависит от способа записи*

]

#h(2em) Не будем томить, и просто запишем сравнительную таблицу с наиболее частыми дифференциальными операторами

#theorem(title: "Вводные для всех операторов")[
  #h(2em) Пусть поля заданы в декартовых координатах и *имеют непрерывные частные производные* (класс $C^1$). 
]

#{
  let ink = rgb("#17283d")
  let accent = rgb("#284d77")
  let separator = rgb("#d5dee9")
  let header(body) = text(fill: white, weight: "bold", body)
  let operator(body) = text(fill: accent, weight: "bold", body)

  set text(lang: "ru", size: 10pt, fill: ink)
  set par(leading: 0.6em, justify: false)

  table(
    columns: (auto, auto, 1fr, auto),
    align: (left + horizon, center + horizon, left + horizon, center + horizon),
    inset: (x: 10pt, y: 9pt),
    stroke: (top: none, x: none, bottom: 0.5pt + separator),
    fill: (_, row) => if row == 0 { ink } else if calc.odd(row) { rgb("#f2f6fb") } else { white },

    table.header(
      header[Оператор],
      header[Обозначение],
      header[Описание],
      header[Тип],
    ),

    operator[Градиент],
    $op("grad") f = nabla f$,
    [Показывает направление и максимальную скорость возрастания скалярного поля],
    [скаляр $arrow.r$ вектор],

    operator[Дивергенция],
    $op("div")upright(F) = nabla dot.op upright(F)$,
    [Характеризует, является ли точка векторного поля источником или стоком векторных линий],
    [вектор $arrow.r$ скаляр],

    operator[Ротор],
    $op("rot")upright(F) = nabla times upright(F)$,
    [Характеризует локальное вращение векторного поля],
    [вектор $arrow.r$ вектор],

    operator[Скалярный лапласиан],
    [$Delta f = (nabla, nabla) f = nabla^2 f$],
    [Сочетание дивергенции с градиентом],
    [скаляр $arrow.r$ скаляр],

    operator[Векторный лапласиан],
    [$Delta overline(A) = Delta A_x overline(i) + Delta A_y overline(j) + Delta A_z overline(k)$],
    [ --- ],
    [вектор $arrow.r$ вектор]
  )
}

#v(1em)

- Формулы для запомиания. *Здесь удобно рассматривать оператор Набла как оператор для скалярного поля и как вектор для векторного поля*

$ op("grad") f = nabla f = (partial f)/(partial x) overline(i) + (partial f)/(partial y) overline(j) + (partial f)/(partial z) overline(k) $

$ op("div") F = nabla dot  F = (nabla, F) = (partial F_x)/(partial x) + (partial F_y)/(partial y) + (partial F_z)/(partial z) $

$ op("rot") F = nabla times F = [nabla, F] = mat(delim: "|", overline(i), overline(j), overline(k); (partial)/(partial x), (partial)/(partial y), (partial)/(partial z); F_x, F_y, F_z) $

$ Delta f = nabla^2 f = nabla dot nabla f = (nabla, nabla f) = (nabla, nabla) f = ((partial)/(partial x^2), (partial)/(partial y^2), (partial)/(partial z^2)) f = \ = (partial^2 f)/(partial x^2) + (partial^2 f)/(partial y^2) + (partial^2  f)/(partial z^2) $

$ Delta overline(A) = ((partial^2 A_x)/(partial x^2) + (partial^2 A_x)/(partial y^2) + (partial^2 A_x)/(partial z^2)) overline(i) + ((partial^2 A_y)/(partial x^2) + (partial^2 A_y)/(partial y^2) + (partial^2 A_y)/(partial z^2)) overline(j) +  \ + ((partial^2 A_z)/(partial x^2) + (partial^2 A_z)/(partial y^2) + (partial^2 A_z)/(partial z^2)) overline(k)   $



- 
#note(title: "Свойства градиента")[



1. Градиент суммы:

$ nabla(u + v) = nabla u + nabla v $

2. Градиент произведения:

$ nabla(u v) = (nabla u) v + u (nabla v) $

3. Однородность:

$ nabla(c dot u) = c dot nabla u "где" c = op("const") $

4. Градиент сложной дифференцируемой функции:

$ nabla f(u) = f^' _u (u) dot nabla u $

$ nabla f(u, v) = f^' _u (u,v) dot nabla u  +f^' _v (u,v) dot nabla v  $

]

*Доказательства:*

1. 

$ nabla (u + v) = (partial (u+v))/(partial x) overline(i) + (partial(u+v))/(partial y) overline(j) + (partial (u+v))/(partial z) overline(k) =^("свойство производной суммы") \ = ((partial u)/(partial x) + (partial v)/(partial x)) overline(i) + ((partial u)/(partial y) + (partial v)/(partial y)) overline(j) +((partial u)/(partial z) + (partial v)/(partial z)) overline(k) = nabla u + nabla v $

2. 

$ nabla(u v) = (partial (u v))/(partial x) overline(i) + (partial(u v))/(partial y) overline(j) + (partial (u v))/(partial z) overline(k) =^("свойство производной произведения") \ = ((partial u)/(partial x) v + u (partial v)/(partial x)) overline(i) + ((partial u)/(partial y) v + u (partial v)/(partial y)) overline(j) + ((partial u)/(partial z) v + u (partial v)/(partial z)) overline(k) = v dot ((partial u)/(partial x) overline(i) + (partial u)/(partial y) overline(j) + (partial u)/(partial z) overline(k)) \ + u dot ((partial v)/(partial x) overline(i) + (partial v)/(partial y) overline(j) + (partial v)/(partial z) overline(k)) = nabla u dot v + u dot nabla v $

3. 

$ nabla(c dot u) = (partial (c dot u))/(partial x) overline(i) + (partial (c dot u))/(partial y) overline(j) + (partial (c dot u))/(partial z) overline(k) =^("свойство однородности производной") \ = c dot (partial u)/(partial x) overline(i) + c dot (partial u)/(partial y) overline(j) + c dot (partial u)/(partial z) overline(k) = c dot nabla u  $

4. 

$ nabla f(u(x,y,z)) = (partial f(u(x,y,z)))/(partial x) overline(i) + (partial f(u(x,y,z)))/(partial y) overline(j) + (partial f(u(x,y,z)))/(partial z) overline(k) = \ =^("свойство производной сложной функции")  = ((dif f)/(dif u) dot (partial u)/(partial x)) overline(i) + ((dif f)/(dif u) dot (partial u)/(partial y)) overline(j) + ((dif f)/(dif u) dot (partial u)/(partial z)) overline(k) $ $ = (dif f)/(dif u) dot ((partial f)/(partial x) overline(i) + (partial f)/(partial y) overline(j) + (partial f)/(partial z) overline(k)) = f^'_ (u) dot nabla u $

#warning(title: "Если придираться, то докажем используемое свойство")[

$ (partial f(u(x,y,z)))/(partial x) =^("def") lim_(h->0) (f(u(x+h,y,z))-f(u(x,y,z)))/(h)  $

$ triangle u = u(x+h,y,z) - u(x,y,z) =^("дифференцируемость u") u_x^' h + o(h) $

$ triangle f = f(u + triangle u) - f(u) =^("дифференцируемость f") f^' _u triangle u + o(triangle u) \ = f^' _u u^' _x h + f^'_u o(h) + o(triangle u) $

$ (partial f(u(x,y,z)))/(partial x) = lim_(h->0)  (f^' _u u^' _x h + f^'_u o(h) + o(triangle u))/h = \ = lim_(h->0) f^' _u u^' _x + lim_(h->0) f^' _u o(h)/h + lim_(h->0) o(triangle u)/(triangle u) dot (triangle u)/h = f^' _u dot u^' _x + f^' _u dot 0 + \ + 0 dot u^' _x = f^' _u dot u^' _x  $

]

- 

#note(title: "Свойства дивергенции")[

1. Линейность:

$ op("div") (lambda overline(A) + mu overline(B)) = lambda op("div") overline(A) + mu op("div") overline(B) "где" lambda "и" mu - op("const") $

2. Умножение на скалярное поле (в каждой точке вектор $A(x,y,z)$ увеличивается в $u(x,y,z)$ раз):

$ op("div") (u  overline(A)) = u dot op("div") overline(A) + nabla u dot overline(A)  $

P.S. первое умножение --- обычное умножение скаляра на скаляр (дивергенция даёт скалярную функцию), второе --- скалярное умножение двух векторов

]

*Доказательства:*

1. $ op("div") (lambda overline(A) + mu overline(B)) = nabla dot (lambda overline(A) + mu overline(B)) =^("линейность скалярного произведения") \ =  lambda (nabla dot overline(A)) + mu(nabla dot overline(B)) = lambda op("div") overline(A) + mu op("div") overline(B)  $

$ "или же можно явно" $

$ op("div") (lambda overline(A) + mu overline(B)) = sum_(i=1)^(n) (partial (lambda A_(x_i) + mu B_(x_i)))/(partial x_i) =^("линейность производной") sum_(i=1)^(n) (lambda (partial A_(x_i))/(partial x_i) + mu (partial B_(x_i))/(partial x_i)) \ = lambda op("div") overline(A) + mu op("div") overline(B) $


2. $ op("div") (u dot overline(A)) = nabla dot u overline(A) = sum_(i=1)^(n) (partial (u A_x_i))/(partial x_i) =^("производная произведения") \ = sum_(i=1)^(n) ((partial u)/(partial x_i) dot A_(x_i) + (partial A_(x_i))/(partial x_i) u) = u dot sum_(i=1)^(n) (partial A_(x_i))/(partial x_i) + sum_(i=1)^(n) (partial u)/(partial x_i) dot A_(x_i)= \  =^("вторая сумма - скалярное произведение градиента и векторного поля")  u dot op("div") overline(A) + nabla u dot overline(A) $

- 

#note(title: "Свойства ротора")[

1. Линейность:

$ op("rot") (lambda overline(A) + mu overline(B)) = lambda op("rot") overline(A) + mu op("rot") overline(B) $

2. Умножение на скалярное поле:

$ op("rot") (u overline(A)) = u dot op("rot") overline(A) + nabla u times overline(A)  $

P.S. первое умножение --- просто умножение вектора ротора на скаляр $u$, второе умножение очевидно векторное

]

*Доказательства:*

1. 
$ (op("rot") (lambda overline(A) + mu overline(B)))_x =  (partial (lambda A_z + mu B_z))/(partial y) - (partial(lambda A_y + mu B_y))/(partial z) =^("линейность производных") \ = lambda ((partial A_z)/(partial y) - (partial A_y)/(partial z)) + mu((partial B_z)/(partial y) - (partial B_y)/(partial z)) = lambda (op("rot") A)_x + mu (op("rot") B)_x  $

#h(2em) Аналогичные равенства координат получаются для координат $y$ и $z$ искомого вектора

2. 

$ (op("rot") (u overline(A)))_x = (partial (u overline(A))_z)/(partial y) - (partial (u overline(A))_y)/(partial z) = (partial (u A_z))/(partial y) - (partial (u A_y))/(partial z) = \ = u (partial A_z)/(partial y) + (partial u)/(partial y) A_z - u (partial A_y)/(partial z) - (partial u)/(partial z) A_y = u((partial A_z)/(partial y) - (partial A_y)/(partial z)) + ((partial u)/(partial y) A_z - (partial u)/(partial z) A_y) = $  $ = u (op("rot") overline(A))_x + (nabla u times overline(A))_x $

#h(2em) Аналогичные равенства координат получаются для координат $y$ и $z$ искомого вектора

#separating_line

#section(level: 1, "Дифференциальные операторы второго порядка")

#{
  let ink = rgb("#17283d")
  let accent = rgb("#284d77")
  let separator = rgb("#d5dee9")
  let stripe = rgb("#f2f6fb")
  let header(body) = text(fill: white, weight: "bold", body)
  let operator(body) = text(fill: accent, weight: "bold", body)
  let empty = align(center, text(fill: rgb("#60748a"))[—])
  let formula(..lines) = stack(dir: ttb, spacing: 5pt, ..lines.pos())

  set text(lang: "ru", size: 10pt, fill: ink)
  set par(leading: 0.6em, justify: false)

  table(
    columns: (auto, 1fr, 1fr, 1.18fr),
    align: (left + horizon, left + horizon, left + horizon, left + horizon),
    inset: (x: 10pt, y: 9pt),
    stroke: (top: none, x: none, bottom: 0.5pt + separator),
    fill: (_, row) => if row == 0 { ink }
      else if row == 1 { accent }
      else if calc.even(row) { stripe }
      else { white },

    table.header(
      table.cell(rowspan: 2, align: left + horizon, header[Внешний \ оператор]),
      table.cell(align: center + horizon, header[Скалярное поле $f = f(x,y,z)$]),
      table.cell(colspan: 2, align: center + horizon, header[Векторное поле $overline(A) = A_x overline(i) + A_y overline(j) + A_z overline(k)$]),
      header[$op("grad")$],
      header[$op("div")$],
      header[$op("rot")$],
    ),

    operator[$op("grad")$],
    empty,
    formula(
      $op("grad") op("div") overline(A) = nabla (nabla dot.op overline(A))$,
    ),
    empty,

    operator[$op("div")$],
    formula(
      $op("div") op("grad") f = nabla dot.op (nabla f) =$,
      $=(nabla, nabla f) = (nabla, nabla) f =  $,
      $= nabla^2 f = Delta f$,
    ),
    empty,
    formula(
      $op("div") op("rot") overline(A) = nabla dot.op (nabla times overline(A)) = 0$,
    ),

    operator[$op("rot")$],
    formula(
      $op("rot") op("grad") f = nabla times nabla f = 0$,
    ),
    empty,
    formula(
      $op("rot") op("rot") overline(A) = nabla times (nabla times overline(A)) =$,
      $= nabla (nabla dot.op overline(A)) - nabla^2 overline(A)= op("grad") op("div") overline(A) - Delta overline(A)$
    ),
  )
}


- $op("rot") op("grad") f = 0$ в силу *теоремы Шварца о равенстве смешанных производных*

$ (op("rot") op("grad") f )_x = partial/(partial y)((partial f)/(partial z)) - (partial)/(partial z)((partial f)/(partial y)) = 0 $


#h(2em) В двух остальных компонентах стоят такие же разности, только по другим парам переменных.

- $op("div") op("rot") overline(A) = 0$ также в силу теоремы Шварца

$ op("div") op("rot") overline(A) = (partial/(partial x), (partial)/(partial y), (partial)/(partial z)) dot ((A_z)^' _y - (A_y)^' _z, (A_x)^' _z - (A_z)^' _x, (A_y)^' _x - (A_x)^' _y) \ = (A_z)^'' _(y x) - (A_y)^'' _(z x) + (A_x)^'' _(z y) - (A_z)^'' _(x y) + (A_y)^'' _(x z) - (A_x)^' _(y z) =^("теорема Шварца") 0 $

#section(level: 1, "Интегральные теоремы теории поля")

TODO: формула Гаусса-Остроградского, Грина, Стокса.

