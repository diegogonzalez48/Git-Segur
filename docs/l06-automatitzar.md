# L6 · Automatitzar sense obrir la porta

!!! abstract "En 1 minut"
    Un workflow és una màquina que executa ordres **amb els teus permisos** cada vegada que passa alguna cosa. La pregunta és sempre la mateixa: **qui pot decidir què executa?** Quatre regles: cap permís per defecte, res de fora sense fixar, cap text d'altri dins d'una ordre i cap secret a prop de codi desconegut.

## L'anatomia

```yaml title=".github/workflows/prova.yml"
name: Prova
on: pull_request          # quan
permissions: {}           # per defecte, res
jobs:
  guions:
    runs-on: ubuntu-26.04 # on
    timeout-minutes: 10
    permissions:
      contents: read      # només el que cal
    steps:
      - uses: actions/checkout@3d3c42e5aac5ba805825da76410c181273ba90b1 # v7.0.1
        with:
          persist-credentials: false
      - run: shellcheck guions/*.sh
```

Forgejo llegeix quasi el mateix, a `.forgejo/workflows`. GitLab té un format propi, `.gitlab-ci.yml`.

## Regla 1 · Cap permís per defecte

`permissions: {}` a dalt, i a cada feina, només el que necessita. Així, si algú hi cola una ordre, el token no li serveix per canviar el repositori.

## Regla 2 · Fixar el que ve de fora

`uses: algú/eina@v2` executa el que **avui** digui l'etiqueta `v2`. I una etiqueta es pot moure.

!!! example "El cas Trivy, març de 2026"
    Un atacant va aconseguir accés al repositori de l'acció oficial de Trivy, un cercador de vulnerabilitats, i va **moure 75 de les 76 etiquetes** cap a codi que robava credencials. Qui havia escrit una versió va executar el codi nou sense canviar ni una línia. Qui havia fixat el número del commit, no.

| Com es fixa | Es pot moure? |
| --- | --- |
| `@main` | Cada dia |
| `@v2`, `@v2.1.0` | Sí, si qui ho manté (o li ha entrat algú) vol |
| `@3d3c42e5…` (40 xifres) | No |

Dependabot llegeix el comentari `# v7.0.1` i proposa l'actualització quan n'hi ha.

!!! warning "Fixar no és confiar"
    El número garanteix que el codi **no canvia**, no que sigui **bo**. Al mateix atac, un commit que només existia en un *fork* es feia passar per l'eina oficial de GitHub: comprova que el commit sigui del repositori original. I una acció fixada en pot cridar d'altres que no ho estan. Per a això, des del 28/10/2026 GitHub ofereix un fitxer de bloqueig, `.github/workflows/actions.lock`, que també fixa les dependències de les dependències. Es genera amb l'extensió `gh actions-lock`.

## Regla 3 · Cap text d'altri dins d'una ordre

Això sembla innocent:

```yaml
- run: |
    echo "Revisant: ${{ github.event.pull_request.title }}"
```

GitHub **primer** substitueix l'expressió i **després** ho dona a Bash. El títol l'escriu qui obre la proposta. Si conté cometes i un punt i coma, ja no és un títol: és codi. Al [lab 4](labs/lab4-flux.md) ho veuràs passar.

La solució és una variable d'entorn, que Bash tracta com a text:

```yaml
- env:
    TITOL: ${{ github.event.pull_request.title }}
  run: |
    printf 'Revisant: %s\n' "$TITOL"
```

Desconfia de tot el que escriu una altra persona: títols, comentaris, noms de branca, missatges de commit.

## Regla 4 · Codi desconegut lluny dels secrets

| Esdeveniment | De qui és el codi | Té secrets? |
| --- | --- | --- |
| `push` | De qui hi pot escriure | Sí |
| `pull_request` des d'un *fork* | **De qualsevol** | No |
| `pull_request_target` | El workflow, vostre; la proposta, de qualsevol | **Sí** |

El tercer és la parany: qui baixa i executa la proposta amb `pull_request_target` dona els secrets a un desconegut. Ha causat tants incidents que, des del **2/12/2026, GitHub el bloqueja per defecte als repositoris públics**. Als privats, no. Si creus que el necessites, gairebé sempre n'hi ha prou amb `pull_request`.

## Runners propis

Un runner propi executa codi **dins de la teva xarxa**.

- Màquina a part, sense res més, i cada feina en un contenidor o màquina nova.
- Dona'l d'alta per a **un** repositori, no per a tot el servidor.
- Mai en un repositori públic: qualsevol pot obrir una proposta.

## Que ho miri una màquina

```bash
zizmor --offline .github/workflows
```

```text
error[unpinned-uses]: unpinned action reference
error[template-injection]: code injection via template expansion
```

[zizmor](https://docs.zizmor.sh/) troba les regles 2 i 3 i part de la resta. El workflow [`auditoria.yml`](https://github.com/diegogonzalez48/Git-Segur/blob/main/.github/workflows/auditoria.yml) d'aquest curs es revisa a si mateix a cada canvi.

## Comprova què has après

??? question "Un tutorial diu `uses: empresa/desplega@v3`. Què fas?"
    Mires qui el manté, llegeixes què fa, busques el commit de `v3` al repositori original i el fixes amb les 40 xifres i el comentari. Si són tres línies de Bash, potser no et cal cap acció.

??? question "El workflow no fa servir cap secret. Tant se val si s'hi injecta codi?"
    No. Encara té el token del repositori (si no li has tret els permisos), pot falsejar el resultat de la comprovació i, en un runner propi, és **dins de la teva xarxa**.

??? question "Els secrets surten amagats amb asteriscos als registres. N'hi ha prou?"
    No. Si algú els dona la volta o els codifica en base64 abans d'escriure'ls, ja no s'assemblen al que s'amaga. I els pot enviar directament a fora.
