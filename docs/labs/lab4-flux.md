# Lab 4 · El títol que executa ordres

| Camp | Valor |
| --- | --- |
| **Objectiu** | Veure com un text es converteix en codi, i arreglar-ho |
| **Lliçons** | L6 i L7 |
| **Durada** | 1 h 15 min |
| **Cal** | Part A: el teu equip. Part B: `git01` del [lab 3](lab3-forgejo.md) i `runner01` |

!!! danger "Només contra el teu servidor"
    Compromís ètic signat. Fer això en un repositori d'altri és un atac, encara que la prova sigui «inofensiva». Aquí tot passa al teu equip o al teu `git01`, amb un secret inventat i ordres que no fan mal.

## Part A · Al teu equip

Aquest workflow saluda cada proposta amb el seu títol:

```yaml title="exemples/lab4-flux/vulnerable.yml"
--8<-- "exemples/lab4-flux/vulnerable.yml"
```

`simula.py` fa els dos passos d'un runner: primer substitueix les expressions, i **després** ho dona a Bash.

```bash
cd exemples/lab4-flux
./simula.py vulnerable.yml 'Canvia el color del menú'
```

### 1. Prediu

Què passarà amb aquest títol?

```bash
./simula.py vulnerable.yml 'Menú"; echo "INJECTAT: $((6*7)), i la clau fa ${#CLAU_WEB} caràcters'
```

??? success "Surt"
    ```text
    --- Bash rep aquest guió:
    echo "Revisant: Menú"; echo "INJECTAT: $((6*7)), i la clau fa ${#CLAU_WEB} caràcters"
    --- i això és el que surt:
    Revisant: Menú
    INJECTAT: 42, i la clau fa 20 caràcters
    ```

    Hi ha un 42 calculat: s'ha **executat**. I el codi ha arribat fins al secret. Aquí només n'ha comptat les lletres.

### 2. Arregla-ho

Copia el fitxer i corregeix-lo **sense mirar** `segur.yml`. Ha de passar aquestes quatre:

- [ ] El mateix títol surt sencer, com a text
- [ ] El secret no és on no cal
- [ ] `permissions` és explícit
- [ ] `zizmor --offline .` no hi troba cap `template-injection` (posa'l a `.github/workflows` en una carpeta de prova)

??? example "Una solució"
    ```yaml title="exemples/lab4-flux/segur.yml"
    --8<-- "exemples/lab4-flux/segur.yml"
    ```

### 3. Tres arreglos que no ho són

Un company proposa aquests. Troba un títol que se'ls salti, o explica per què no n'hi ha prou:

1. Canviar les cometes dobles per simples.
2. Treure els punts i coma del títol abans d'escriure'l, amb `sed`, dins del mateix `run`.
3. Amagar el secret als registres.

??? tip "Pista"
    1: un títol també pot portar una cometa simple. 2: quan el `sed` s'executa, la substitució ja s'ha fet. 3: qui executa codi no necessita el registre.

## Part B · En un runner de debò

A `git01`, com a administrador, dona d'alta un runner **només per a aquest repositori**. El guió també activa les accions:

```bash
sudo exemples/lab4-flux/runner-alta.sh nora/web        # ensenya UUID i TOKEN una vegada
```

A `runner01`, amb `git01.empresa.lab` a `/etc/hosts` i una còpia de `/etc/forgejo/tls.crt`:

```bash
sudo exemples/lab4-flux/runner.sh UUID TOKEN tls.crt
```

??? example "runner.sh"
    ```bash title="exemples/lab4-flux/runner.sh"
    --8<-- "exemples/lab4-flux/runner.sh"
    ```

Al web de Forgejo:

1. A `nora/web`, *Configuració*: activa les accions i crea el secret `CLAU_WEB` amb un valor **inventat**.
2. Puja `vulnerable.yml` a `.forgejo/workflows/` en una branca nova.
3. Obre la proposta amb el títol del punt 1. Mira el registre.
4. Canvia'l per la teva versió i torna-hi.

??? success "Al runner de les proves"
    ```text
    Revisant: Menú
    INJECTAT: 42, i la clau fa 20 caràcters
    ```
    ```text
    Revisant: Menú"; echo "INJECTAT: $((6*7)), i la clau fa ${#CLAU_WEB} caràcters
    ```

!!! warning "Un detall del runner"
    L'usuari `runner` és al grup `docker`, i això equival a **ser root** a `runner01`. Per això és una màquina a part, sense res més. Si ho vols estrènyer, mira el mode *rootless* a [Docker CE segur](https://diegogonzalez48.github.io/Docker-CE-Segur/).

## Lliurament

1. El registre abans i després.
2. La teva versió del workflow, comentada.
3. Les respostes del punt 3.
4. Una llista de cinc textos més que un desconegut pot controlar en un repositori.
