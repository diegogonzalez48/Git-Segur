# C · Plantilles

Per copiar i adaptar.

## Incident: secret filtrat

| Camp | Valor |
| --- | --- |
| Detectat el (dia i hora), per | |
| Què és, i què obre | |
| Primer commit on surt, i data | |
| Repositori públic o privat? Hi ha *forks*? | |
| **Anul·lat el (hora), per** | |
| Registres revisats: des de quan, i resultat | |
| Clau nova posada a | |
| S'ha avisat a | |
| Hi ha dades personals? Qui ho valora | |
| Es reescriu la història? Per què sí o no | |
| Què canviem perquè no torni a passar | |

## Avís als companys, si es reescriu la història

> **Avui a les 16 h es reescriu la història de `web`.**
> Per què: hi havia una clau. Ja està anul·lada, no cal córrer.
>
> **Abans de les 16 h**, pugeu les branques que us interessin.
> **Després**, esborreu la vostra còpia i torneu a clonar.
> **No feu `git pull`** a la còpia vella: tornaria a pujar el que hem tret.
>
> Dubtes: aquí mateix. Us aviso quan estigui.

## Llista de comprovació d'un repositori nou

- [ ] `.gitignore` abans del primer commit
- [ ] Privat, si no hi ha una raó per al contrari
- [ ] Llicència, si és públic
- [ ] `main` protegida: proposta, una aprovació, sense `--force`
- [ ] Les aprovacions caduquen si hi ha commits nous
- [ ] Dos administradors, no un ni deu
- [ ] Detecció de secrets activa
- [ ] Workflows amb `permissions: {}` i accions fixades
- [ ] Algú rep les propostes de Dependabot, i les mira
- [ ] Al README: què és, com es prova i qui se'n fa càrrec

## Baixa d'una persona

- [ ] Accés tret, el mateix dia
- [ ] Repositoris personals amb feina de l'empresa, traspassats
- [ ] Claus de desplegament i tokens que va crear, canviats
- [ ] Runners i webhooks al seu nom, revisats
- [ ] Secrets que coneixia, **canviats**

## Text d'una proposta

```markdown title=".github/pull_request_template.md"
## Què canvia i per què

## Com s'ha provat

## Com es desfà

- [ ] No hi ha cap secret ni dada personal
- [ ] Si toca workflows, ho he dit al títol
```
