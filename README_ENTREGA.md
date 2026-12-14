# MARVEL: La guerra de las ramas del multiverso

**Práctica guiada de Git: ramas, fusiones, trabajo remoto con GitHub y conflictos**
**Autor:** Adrián Rodríguez Martínez ([@adrirgmez](https://github.com/adrirgmez))

---

## Repositorios entregados

| Parte | Repositorio en GitHub | Ramas publicadas |
|---|---|---|
| Parte 1: multiverso individual | [adrirgmez/marvel-multiverso](https://github.com/adrirgmez/marvel-multiverso) | `main`, `universo-ironman`, `universo-capitan`, `universo-thor` |
| Partes 2 y 3: Endgame en equipo y conflicto | [adrirgmez/avengers-endgame-equipo](https://github.com/adrirgmez/avengers-endgame-equipo) | `main`, `portal-strange`, `armadura-final`, `stormbreaker`, `final-capitan` |

Contenido de este repositorio (`marvel-multiverso`):

```
marvel-multiverso/
├── README.md               ← README de la práctica (Tierra-616)
├── personajes/             ← vengadores.txt, capitan.txt, thor.txt
├── README_ENTREGA.md       ← este documento
├── capturas/               ← 28 capturas de la terminal, una por misión o paso
└── evidencias/             ← salida completa de cada comando, en texto
    ├── parte1_multiverso_individual.txt
    ├── parte2_endgame_equipo.txt
    ├── parte3_conflicto.txt
    └── script_practica.ps1  ← script que reproduce la práctica de principio a fin
```

> **Cómo se hizo el trabajo en equipo:** las Partes 2 y 3 se hicieron con dos clones independientes del repositorio de
> GitHub: el **Alumno A (Iron Man)**, que crea el repositorio, integra las ramas y resuelve el conflicto, y el **Alumno B (Thor)**,
> que clona el repositorio y trabaja en sus propias ramas. Cada uno tiene su propia identidad de commit.
> Todos los `push`, `fetch`, `pull` y `clone` se hicieron contra `https://github.com/adrirgmez/avengers-endgame-equipo.git`.

---

## PARTE 1: El multiverso individual

### Misión 0: La línea temporal original (Tierra-616)

```bash
mkdir marvel-multiverso
cd marvel-multiverso
git init -b main
# se crean README.md y personajes/vengadores.txt
git add .
git commit -m "Inicio de la linea temporal Tierra-616"
git status
git log --oneline
git branch
```

![Misión 0](capturas/01_mision_0_la_linea_temporal_original.png)

✅ **Checkpoint 1:** repositorio con `main`, dos archivos, un primer commit y el directorio de trabajo limpio.

### Misión 1: El universo de Iron Man

```bash
git switch -c universo-ironman
# se añade la sección "UNIVERSO IRON MAN" a personajes/vengadores.txt
git add .
git commit -m "Iron Man desarrolla Mark 85"
git switch main
```

![Misión 1](capturas/02_mision_1_el_universo_de_iron_man.png)

**Investigación 1**

**a) Al volver a `main`, ¿qué ha pasado con los cambios de Iron Man? ¿Se han perdido?**
En `main` el archivo solo muestra la lista original de Vengadores. Los cambios **no se han perdido**: están guardados
en el commit de la rama `universo-ironman`. Al hacer `git switch main`, Git cambia los archivos del directorio de trabajo
a como estaban en el último commit de `main`, donde todavía no existe la Mark 85.

![Investigación 1a](capturas/03_investigacion_1a_contenido_de_vengadores_txt_en_ma.png)

**b) Tras `git switch universo-ironman`, ¿qué aparece y por qué?**
Vuelve a aparecer la sección "UNIVERSO IRON MAN". Cada rama apunta a su propio commit, y Git reconstruye los archivos
según la rama activa. Cada rama es una realidad distinta del proyecto.

![Investigación 1b](capturas/04_investigacion_1b_contenido_de_vengadores_txt_en_un.png)

### Misión 2: El universo del Capitán América

```bash
git switch main
git switch -c universo-capitan
# se crea personajes/capitan.txt
git add .
git commit -m "Capitan America organiza la resistencia"
git branch
git log --oneline --all --graph --decorate
```

![Misión 2](capturas/05_mision_2_el_universo_del_capitan_america.png)

### Misión 3: El universo de Thor (sin guía)

```bash
git switch main
git switch -c universo-thor
# personajes/thor.txt: Thor y Stormbreaker
git add personajes/thor.txt
git commit -m "Thor llega con Stormbreaker"
# se añade una nueva habilidad contra Thanos
git add personajes/thor.txt
git commit -m "Thor obtiene una nueva habilidad contra Thanos"
git branch
```

Resultado: cuatro ramas (`main`, `universo-capitan`, `universo-ironman`, `universo-thor`), y `universo-thor` tiene **dos commits independientes**.

![Misión 3](capturas/06_mision_3_el_universo_de_thor.png)

### Reto de comprobación

| Pregunta | Respuesta |
|---|---|
| 1. ¿Qué comando crea una rama y cambia a ella directamente? | `git switch -c nombre` |
| 2. Si hago un commit en `universo-thor`, ¿aparece automáticamente en `main`? | **No, las ramas evolucionan por separado** |
| 3. ¿Qué comando muestra el grafo de commits de todas las ramas? | `git log --oneline --all --graph --decorate` |

**Puntuación: 3 / 3**

### Misión 4: Doctor Strange reúne las realidades

```bash
git switch main
git merge universo-capitan    # Fast-forward
git merge universo-thor       # Merge made by the 'ort' strategy
git merge universo-ironman    # Merge made by the 'ort' strategy
git log --oneline --all --graph --decorate
git status
```

La primera fusión es *fast-forward*: `main` no tenía commits nuevos y solo avanza el puntero. Las otras dos crean un
**commit de fusión**, porque `main` ya había avanzado y las historias se habían separado. En ningún caso hay conflicto,
porque cada universo modifica archivos distintos.

![Misión 4](capturas/07_mision_4_doctor_strange_reune_las_realidades.png)

**Historial final de la Parte 1:**

```
*   3236e54 (HEAD -> main, origin/main) Merge branch 'universo-ironman'
|\
| * 42d2ce8 (origin/universo-ironman, universo-ironman) Iron Man desarrolla Mark 85
* |   355d330 Merge branch 'universo-thor'
|\ \
| * | 63e364e (origin/universo-thor, universo-thor) Thor obtiene una nueva habilidad contra Thanos
| * | f4281d9 Thor llega con Stormbreaker
| |/
* / a1b345a (origin/universo-capitan, universo-capitan) Capitan America organiza la resistencia
|/
* d0326ab Inicio de la linea temporal Tierra-616
```

![Historial Parte 1](capturas/26_1_historial_final_parte1.png)

✅ **Checkpoint 2:** `main` contiene `capitan.txt`, `thor.txt` y la Mark 85 en `vengadores.txt`, y las tres ramas siguen existiendo.
Después se publicó todo en GitHub con `git remote add origin https://github.com/adrirgmez/marvel-multiverso.git` y `git push -u origin --all`.

---

## PARTE 2: La batalla final de Endgame (trabajo en equipo)

### Misión 5: El cuartel general de los Vengadores (Alumno A)

```bash
# en GitHub: repositorio privado avengers-endgame-equipo, sin archivos iniciales
mkdir avengers-endgame-equipo
cd avengers-endgame-equipo
git init -b main
# README.md "AVENGERS ENDGAME"
git add .
git commit -m "Creacion del cuartel de los Vengadores"
git remote add origin https://github.com/adrirgmez/avengers-endgame-equipo.git
git push -u origin main
# en GitHub: Settings → Collaborators → invitar al compañero (Alumno B)
```

![Misión 5](capturas/08_mision_5_el_cuartel_general_alumno_a.png)

### Misión 6: Doctor Strange abre un portal (Alumno B)

```bash
git clone https://github.com/adrirgmez/avengers-endgame-equipo.git
cd avengers-endgame-equipo
git branch
git status
git switch -c portal-strange
# se crea misiones/portales.txt
git add .
git commit -m "Doctor Strange abre portales"
git push -u origin portal-strange
```

![Misión 6](capturas/09_mision_6_doctor_strange_abre_un_portal_alumno_b.png)

✅ **Checkpoint 3:** la rama `portal-strange` está en GitHub.

![Checkpoint 3](capturas/10_checkpoint_3_ramas_en_el_remoto.png)

### Misión 7: Tony Stark recibe los refuerzos

```bash
# Alumno A
git fetch origin
git branch -a                    # aparece remotes/origin/portal-strange
git log --oneline --all --graph
git switch main
git merge origin/portal-strange
git push origin main
# Alumno B
git switch main
git pull origin main
```

![Misión 7 - Alumno A](capturas/11_mision_7_tony_stark_recibe_los_refuerzos_alumno_a.png)
![Misión 7 - Alumno B](capturas/12_mision_7_sincronizacion_alumno_b.png)

### Misión 8: Dos héroes, dos misiones simultáneas (sin guía)

```bash
# Alumno A (Iron Man)
git switch -c armadura-final
# misiones/armadura.txt: cómo funciona la Mark 85
git add .
git commit -m "Iron Man prepara la armadura final Mark 85"
git push -u origin armadura-final

# Alumno B (Thor)
git switch -c stormbreaker
# misiones/stormbreaker.txt: cómo usará Thor su arma
git add .
git commit -m "Thor prepara Stormbreaker para la batalla"
git push -u origin stormbreaker

# Alumno A integra ambas ramas y publica
git fetch origin
git switch main
git merge armadura-final
git merge origin/stormbreaker
git push origin main

# Alumno B se sincroniza
git switch main
git pull origin main
```

![Misión 8 - armadura-final](capturas/13_alumno_a_rama_armadura_final.png)
![Misión 8 - stormbreaker](capturas/14_alumno_b_rama_stormbreaker.png)
![Misión 8 - integración](capturas/15_alumno_a_integra_ambas_ramas_en_main_y_publica.png)
![Misión 8 - sincronización](capturas/16_alumno_b_descarga_el_main_actualizado.png)

---

## PARTE 3: El verdadero peligro del multiverso (conflicto)

### Misión 9

**Preparación:** el Alumno A crea `final.txt` en `main` ("Resultado: Batalla pendiente"), hace commit y push. El Alumno B hace `git pull origin main`.

![Preparación A](capturas/17_preparacion_alumno_a.png)
![Preparación B](capturas/18_preparacion_alumno_b.png)

**Alumno A:** crea la rama `final-ironman` y cambia la línea a `Resultado: Iron Man derrota a Thanos`.

![final-ironman](capturas/19_mision_9_alumno_a_final_ironman.png)

**Alumno B:** crea la rama `final-capitan`, cambia **la misma línea** a `Resultado: Capitan America derrota a Thanos` y la publica.

![final-capitan](capturas/20_mision_9_alumno_b_final_capitan.png)

**Alumno A** integra los dos finales:

```bash
git switch main
git merge final-ironman          # Fast-forward
git fetch origin
git merge origin/final-capitan   # CONFLICT (content): Merge conflict in final.txt
```

![Conflicto](capturas/21_mision_9_alumno_a_integra_ambos_finales.png)

**Archivo con los marcadores de conflicto:**

![Marcadores](capturas/22_archivo_con_marcadores_de_conflicto.png)

**Resolución acordada por el equipo:** se quitan los marcadores y se deja el final común, sin tocar el resto del archivo.

```
FINAL DE ENDGAME

Villano: Thanos
Resultado: Los Vengadores derrotan juntos a Thanos
Destino de Iron Man: Desconocido
Destino del universo: Incierto
```

```bash
git add final.txt
git commit -m "Resolucion del conflicto del multiverso"
git push origin main
# Alumno B
git pull origin main
```

![Resolución](capturas/23_resolucion_del_conflicto.png)
![Alumno B sincroniza](capturas/24_alumno_b_sincroniza.png)

### Historial final del equipo

```
*   ec7806c (HEAD -> main, origin/main, origin/HEAD) Resolucion del conflicto del multiverso
|\
| * 565ed98 (origin/final-capitan) Capitan America define el final
* | 867c944 (final-ironman) Iron Man define el final
|/
* 0a6cbce Se prepara el final de Endgame
*   f1978a5 Merge remote-tracking branch 'origin/stormbreaker'
|\
| * 0ba34ad (origin/stormbreaker) Thor prepara Stormbreaker para la batalla
* | b47f934 (origin/armadura-final, armadura-final) Iron Man prepara la armadura final Mark 85
|/
* f725b96 (origin/portal-strange) Doctor Strange abre portales
* 563a462 Creacion del cuartel de los Vengadores
```

![Checkpoint 4](capturas/25_checkpoint_4_historial_final_alumno_a.png)
![Historial final del equipo](capturas/27_2_historial_final_equipo.png)

✅ **Checkpoint 4:** `main` contiene `README.md`, `misiones/portales.txt`, `misiones/armadura.txt`,
`misiones/stormbreaker.txt` y `final.txt` con el final acordado, sin marcadores. Los dos alumnos están
sincronizados con `origin/main` y tienen el directorio de trabajo limpio.

### Ramas publicadas en GitHub

![Ramas en GitHub](capturas/28_3_ramas_publicadas_en_github.png)

---

## Reflexión: diferencias entre los comandos

| Comando | Qué hace | Ámbito |
|---|---|---|
| `git switch` | Cambia la rama activa y actualiza los archivos del directorio de trabajo. Con `-c` crea la rama y cambia a ella. | Local |
| `git merge` | Integra en la rama actual la historia de otra rama. Puede ser *fast-forward* (solo avanza el puntero), crear un commit de fusión o dar conflicto si ambas ramas cambian las mismas líneas. | Local |
| `git fetch` | Descarga commits y ramas nuevas del remoto a `origin/*` **sin tocar** tus ramas ni tus archivos. Sirve para revisar antes de integrar. | Remoto → local (solo referencias) |
| `git pull` | Equivale a `git fetch` seguido de `git merge`. Descarga y además integra en la rama actual. | Remoto → local (integra) |
| `git push` | Sube los commits de tu rama local al remoto para que el equipo pueda verlos. | Local → remoto |

### Conclusiones

- Una rama es una línea de evolución independiente del proyecto: lo que se hace en una no afecta a las demás hasta que se fusiona.
- Cuando cada rama toca archivos distintos, Git fusiona automáticamente. El conflicto solo aparece cuando dos ramas cambian **las mismas líneas** de forma distinta.
- Un conflicto no es un error. Git no puede decidir solo qué versión es la correcta y lo deja en manos del equipo, que debe acordarlo, editar el archivo y terminar con `add` y `commit`.
- `fetch` es más seguro que `pull` cuando quieres ver primero qué han subido los compañeros antes de integrarlo.
- GitHub hace de "cuartel general": es la copia común con la que cada miembro del equipo sincroniza su trabajo mediante `push` y `pull`.

---

## Lista de comprobación

- [x] Repositorio individual creado con el primer commit
- [x] Tres ramas individuales (`universo-ironman`, `universo-capitan`, `universo-thor`)
- [x] Cambio entre ramas comprobado (Investigación 1)
- [x] Ramas individuales fusionadas en `main`
- [x] Repositorio de GitHub compartido para el equipo
- [x] `portal-strange` creada y publicada
- [x] Ramas de Iron Man (`armadura-final`) y Thor (`stormbreaker`) desarrolladas en colaboración
- [x] Ramas remotas fusionadas y los dos alumnos sincronizados
- [x] Conflicto provocado y resuelto
- [x] Historial final y conclusiones documentados
