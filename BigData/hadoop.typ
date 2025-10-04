#align(center)[
#set text(16pt)
= Hadoop
]\

== Correcion de datos
- Por medio del uso de checksums para poder validar datos
  - Se utiliza CRC32

=== Creacion de archivos
- El cliente usa el checksum de 512 bytes
- DataNode almacena la suma de comprobacion

=== Acceso a archivos
- El cliente recupera los datos y el checksum
- Si la validacion falla se prueban otras replicas

== Fallo del NameNode
- Registro de transacciones almacenado en multiples directorios
 - Un directorio en el sistema local
 - Un directorio en el sistema remoto
  - NFS
  - CIFS

-  Necesidad de desarrollar una solucion real de alta disponibilidad

== Flujo de datos MapReduce
+ Se tiene un input hacia el HDFS
+ Parti automaticamente en secciones o chunks
+ Produce resultados intermedios que pueden ser ordenados o copiados
+ Se realiza el reduce

= Programacion de Hadoop
== Mapper
- Asigna pare clave/valor de entrada a un conjunto de parees clave/valor intermedios
- Un mapa es una tarea individual
  - Transforman los registros de entrada en intermedios
    - No es necesario que sean del mismo tipo los de salida que los de entrada
- Genera una tarea de mapeo para cada *InputSlip* generado por el *InputFormat*
- Orden
  + Llamada a setup
  + Llamada a map
  + LLamada a cleanup


fnifneifehuihnjuihybhutrfdrttgghyu7rd