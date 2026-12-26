# L3 · Propostes i revisió

!!! abstract "En 1 minut"
    Ningú no canvia `main` directament: es fa una proposta, una altra persona la mira i llavors entra. No és desconfiança. És la manera que un error, o un compte robat, **necessiti dues persones** per arribar a producció.

## El camí d'un canvi

```text
branca ──► proposta ──► comprovació automàtica ──► revisió d'una altra persona ──► main
```

GitHub i Forgejo en diuen *pull request*; GitLab, *merge request*. És el mateix.

## Protegir `main`

=== "GitHub"

    *Settings → Rules → Rulesets → New branch ruleset*, per a la branca per defecte:

    - *Restrict deletions* i *Block force pushes*
    - *Require a pull request before merging*, amb una aprovació com a mínim
    - *Dismiss stale pull request approvals when new commits are pushed*
    - *Require status checks to pass*, si tens comprovacions
    - *Bypass list*: buida

    !!! warning "El pla gratuït"
        En repositoris **privats**, les branques protegides i la revisió obligatòria demanen un pla de pagament. En els públics són gratuïtes.

=== "Forgejo"

    *Configuració → Branques → Afegeix una regla*, amb el nom `main`:

    - Desactiva la pujada directa
    - Una aprovació necessària
    - Anul·la les aprovacions antigues quan hi ha commits nous

    Tot és al programa, sense pla de pagament.

=== "GitLab"

    *Settings → Repository → Protected branches*: a `main`, *Allowed to push: No one*.

    Les aprovacions **obligatòries** són del pla Premium. A la versió gratuïta es pot aprovar, però no exigir-ho.

Al servidor del [lab 3](labs/lab3-forgejo.md), algú que ho intenta igualment rep això:

```text
remote: Forgejo: Not allowed to push to protected branch main
 ! [remote rejected] main -> main (pre-receive hook declined)
```

!!! danger "🔒 L'aprovació que caduca"
    Sense l'opció d'anul·lar aprovacions antigues, el truc és fàcil: proposes un canvi innocent, te l'aproven i llavors hi afegeixes el que volies colar.

## Què es mira en una revisió

| Pregunta | On mirar |
| --- | --- |
| Fa el que diu el títol, i **només** això? | Fitxers que no hi haurien de ser |
| Hi ha cap secret, ni que sigui «de prova»? | `.env`, adreces amb usuari i contrasenya |
| Toca l'automatització? | `.github/workflows`, `.forgejo/workflows`, `.gitlab-ci.yml` |
| Afegeix algú de fora? | Dependències i *actions* noves |
| Baixa cap protecció? | `chmod 777`, `verify=False`, `curl -k` |
| Com es desfà? | Si no ho sap ningú, encara no és hora |

El tercer punt val per tots: qui canvia l'automatització canvia **què s'executa amb els permisos del repositori**. Un fitxer `CODEOWNERS` fa que aquests canvis els hagi de mirar algú concret:

```text title=".github/CODEOWNERS"
/.github/  @nom-de-qui-se-n-ocupa
```

## Permisos: els justos

| Rol | Pot | Dona'l a |
| --- | --- | --- |
| Lectura | Clonar i comentar | Qui ho consulta |
| Escriptura | Pujar branques i, segons com, **llegir secrets amb un workflow** | Qui hi treballa |
| Administració | Tot, inclòs treure les proteccions | Dues persones, no deu |

Quan algú plega, treu-li l'accés **el mateix dia** i revisa les claus de desplegament i els tokens que va crear. Mira [Identitat segura](https://diegogonzalez48.github.io/Identitat-Segura/).

## Prova-ho

Per parelles, en un repositori de prova públic i **sense res de real**:

1. Protegiu `main`. Intenteu pujar-hi directament.
2. Un obre una proposta amb un error a propòsit. L'altre l'ha de trobar.
3. Qui l'ha obert l'aprova ell mateix. Es pot?
4. Amb la proposta aprovada, afegiu-hi un commit. Continua aprovada?

## Comprova què has après

??? question "Soc l'única persona del projecte. Serveix de res protegir `main`?"
    Sí: et protegeix de tu a les dues de la matinada, i d'algú amb el teu token. Bloqueja `--force` i exigeix les comprovacions automàtiques encara que no puguis exigir una segona persona.

??? question "La revisió hauria aturat la clau filtrada del lab 1?"
    Potser no hauria entrat a `main`, però en revisar-la **ja estava pujada**. La revisió arriba tard per als secrets: cal aturar-los abans del commit.
