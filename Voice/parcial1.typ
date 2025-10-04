#align(center)[
  #set text(16pt)
  = Parcial 1 reconocimiento de voz
]

= Introduccion
== Que es y para que sirve el reconocimiento de voz
- Para convertir audio hablado a texto o comandos
- Identificar las palabras pronunciadas y entender su signifiado

== Ventajas del reconocimiento de voz
- Comunicacion rapida y agradable
- Liberacion de otros recursos como mano o vista
- Permitir movilidad
- Reduccion de interfaces de control
- Mejoras de accesibilidad
  - Apoyo a minusvalidos
- Aumento de productividad

== Problematicas
- Variabilidad del locutor
  - Intralocutos o interlocutor
- Forma de hablar
  - Acento, velocidad, tono, volumen
  - Coarticulacion
    - Es la influencia que tienen los fonemas entre si
- Vocabulario
  - A mas palabras mas complejidad y dificultad de deteccion
- Entorno como ruido de fondo

== Clasificacion
=== Objetivo del reconocedor
- Palabras aisladas
- Habla conectada
- Habla continua

=== Segun el locutor
- Dependiente del locutor
- Multilocutor
- Independiente del locutor

=== Segun el vocabulario
- Vocabulario pequeño
  - Menos de 100 palabras
- Vocabulario mediano
  - Entre 100 y 1000 palabras
- Vocabulario grande
  - Mas de 1000 palabras

=== Segun el medio
- Telefonico
- Microfonico

== Fases de un reconocedor
=== Entrenamiento
- Ensenar al reconocedor modelos o patrones de vocabulario

=== Reconocimiento
- Analizar el sonido recibido y clasificarlo asignandole una palabra del vocabulario

=== Diagrama general de un sistema de reconocimiento de voz
+ Preprocesado
  - Normalizar
  - Ecualizar
  - Eliminar ruido
+ Segmentacion
  - Dividir la señal en partes (10-20ms)
+ Extraccion de caracteristicas
  - Transformar la informacion de un bloque en un conjunto reducido de parametros
  - Obtencion de los vectores de caracteristicas
  - Tecnicas
    - Banco de filtros
    - Transformadas
      - FFT
      - DCT
    - Prediccion lineal (LPC)
    - MFCC : Mel Frequency Cepstral Coefficients
+ Clasificacion
 - Ajuste de plantillas o patrones
  - Comparar la secuencia de vectores de caracteristicas con las plantillas almacenadas, seleccionando la mas parecida por distancias
   - Alineamiento temporal optimo
   - DTW : Dynamic Time Warping
     - Para cada plantilla se intenta encontrar el alineamiento entre los dos patrones a comparar
      - Se calcula la distancia minima entre los dos patrones
      - Suma las distancias parciales a lo lago del camino
    - Solo funciona con palabras aisladas y depende completamente del vocabulario y locutor
  - Redes neuronales
  - Modelos ocultos de Markov (HMM)
    - Modelo estadistico que representa la probabilidad de una secuencia de observaciones
      - Cada palabra se representa por un HMM
      - Se calcula la probabilidad de que la secuencia de vectores de caracteristicas haya sido generada por cada uno de los modelos
      - Se selecciona el modelo con mayor probabilidad
      - Permite reconocer habla continua e independiente del locutor

= Senales
- Funcion de una o mas variables que representan una magnitud fisica
- Informacion
  - Conocimiento de algo desconocido o inesperado
- Mensaje
  - Manifestacion fisica de la informacion
  - Representacion de la informacion en un formato adecuado para su transmision
- Sistema
  - Interconexion de dispositivos o circuitos para efectuar una operacion sobre la senal
== Partes de una senal
- Emisor
  - Genera la senal
  - Adapta la senal al medio fisico buscando fidelidad

== Partes que afectan a la senal
- Ruidos
  - Generados por el emisor, receptor, el canal o los medios materiales
  - Ineviatbles y aleatorios
- Interferencias
  - Perturbaciones fisicas por la superposicion de otras senales
  - Se evitan con apantallamiento o limitacion de banda de frecuencia
- Distorsiones
  - Cambian la forma de la senal por el funcionamiento imperfecto del sistema
  - Desaparece con un diseno correcto del sistema

== Clasificacion de senales
- Aleatorias
  - Hay incertidumbre en sus valores
  - Solo se pueden caracterizar estadisticamente
  - Todas las senales son de este caracter, pero algunas por su regularidad se pueden tratar como deterministas
- Deterministicas
  - Sus valores estan especificados para cualquier instante de tiempo
- Reales y complejas
  - Reales : toman valores reales
  - Complejas : toman valores complejos
- Continuas o analogicas
  - Definidas para cualquier valor de tiempo
- Discretas
  - Definidas solo en instantes de tiempo determinados
- Cuantificadas
  - Senales discretas que su amplitud solo puede tomar un numero finito de valores
- Digitales
  - Estan definidas en un intervalo de tiempo y solo pueden tomar un numero finito de valores
- Periodicas y aperiodicas
  - Periodicas : se repiten en el tiempo $x(t) = x(t + T)$
  - Aperiodicas : no se repiten en el tiempo

== Frecuencia angular
$
  omega &= 2pi / T\
  &= 2pi f\
$
- T : periodo en segundos
- f : frecuencia en Hz
$
  T = 2pi / omega\
$

== Determinar si una senal es periodica y su periodo
- Usando la definicion de periodicidad $x(t) = x(t + T)$
- Basada en el conocimiento de la periodicidad de las funciones sinusoidales

=== Ejemplo
$
  x(t) = sin(2t) + cos(2t)
$

==== Metodo 1
$
  sin(2t) + cos(2t) &= sin(3t + 3T_1) + cos(2t + 2T_2)\
  &= sin(3t)cos(3T_1) + cos(3t)sin(3T_1) + cos(2t)cos(2T_2) - sin(2t)sin(2T_2)\
$

$
  cos(3TT_1) &= 1 & sin(3T_1) &= 0\
  cos(2T_2) &= 1 & sin(2T_2)
$

$
T_1 = 2pi / 3\
T_2 = pi
$

$
  T_1/T_2 = 2/3\
  T = "mcm"(T_1, T_2) = 2pi
$

==== Metodo 2
$
  omega_1 = (2pi) / T_1 = 2pi/3\
  omega_2 = (2pi) / T_2 = pi
$

$
  T_1/T_2 = 2/3\
  T = "mcm"(T_1, T_2) = 2pi
$

= Energia y potencia de una senal
== Energia
- Cantidad de trabajo que puede realizar una senal
$
  E &= integral_(-infinity)^(infinity) |x(t)|^2 "dt"\
  &= limits(lim)_(x->infinity) integral_(-T/2)^(T/2) |x(t)|^2 "dt"\
$

- Para que una senal sea de energia su energia debe ser finita y su potencia cero

=== Tiempo discreto
- La energia se calcula con sumas
$  E &= sum_(n=-infinity)^(infinity) |x[n]|^2 $

== Potencia
- Capacidad de producir o consumir energia en un determinado intervalo de tiempo
$
  P &= lim_(T->infinity) 1/T integral_(-T/2)^(T/2) |x(t)|^2 "dt"\
  &= limits(lim)_(T->infinity) 1/(2T) integral_(-T)^(T) |x(t)|^2 "dt"\
$

- Para que una senal sea de potencia su potencia debe ser finita y su energia infinita

=== Tiempo discreto
- La potencia se calcula con sumas
$  P &= lim_(N->infinity) 1/(2N+1) sum_(n=-N)^(N) |x[n]|^2 $

= Funciones de singularidad
- Modelos matematicos ideales los cuales no aparecen en sistemas reales
- Se usan para analizar y caracterizar sistemas
- Permiten evaluar expresiones complejas
== Funcion signo
- Cambia de signo a partir de un valor especificado en el tiempo

$ f(x) = cases(
  1 "si" x >= 0,
  0 "si" x < 0,
)
$

== Impulso unitario
- Denominada tambien como dirac o delta de kronecker
- Funcion cuya duracion en el tiempo es muy corta
- Tiende a 0
- Su amplitud se acerca a infinito

$
  delta(t) = cases(
    infinity "si" t = 0,
    0 "si" t != 0,
  )\
  integral_(-infinity)^(infinity) delta(t) "dt" = 1\
$

== Escalon unitario
- Tiene valor de 1 a partir de un instante de tiempo

$
  u(t) = cases(
    1 "si" t >= 0,
    0 "si" t < 0,
  )\
$

== Secuencia escalon unitario
- Version discreta de la funcion escalon unitario
$
  u[n] = cases(
    1 "si" n >= 0,
    0 "si" n < 0,
  )\
$

= Serie de fourier
== Serie trigonometrica de fourier
- Cualquier senal periodica puede representarse como la suma de senos y cosenos
$  x(t) = a_0 + sum_(n=1)^(infinity) [ a_k cos(k omega_0 t) + b_k sin(k omega_0 t) ], -infinity < t < infinity $

$a_0, a_k, b_k$ son los coeficientes de la serie de Fourier. es decir numeros reales
$omega_0 = 2\pi / T_0$  es la frecuencia angular fundamental
$T_0$ es el periodo fundamental
$T$ es el periodo fundamental

$
a_k = 2/T integral_(0)^(T)x(t)cos(k omega_0 t) "dt", k = 1, 2, ...\
b_k = 2/T integral_(0)^(T)x(t)sin(k omega_0 t) "dt", k = 1, 2, ...
$

- Pueden integrarse mediante la integracion sobre cualquier periodo completo
$
  a_k = 2/T integral_(-T/2)^(T/2)x(t)cos(k omega_0 t) "dt", k = 1, 2, ...
$