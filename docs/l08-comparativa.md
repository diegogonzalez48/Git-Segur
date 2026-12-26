# L8 · GitHub, GitLab o Forgejo

!!! abstract "En 1 minut"
    El Git és el mateix a tots tres. El que canvia és **qui administra el servidor**, què ve inclòs i què es paga. Per a projectes públics, GitHub. Per aprendre a administrar i per tenir-ho a casa amb poca màquina, Forgejo. Quan l'empresa ho vol tot en una sola eina i té recursos, GitLab.

## Mesurat, no llegit

Els dos servidors, acabats d'instal·lar i sense ningú treballant-hi, en una màquina de proves de 4 nuclis i 16 GB (26/12/2026):

| | Forgejo 15.0.15 | GitLab CE 19.7.0 |
| --- | --- | --- |
| Memòria en repòs | **entre 100 i 200 MB**, segons com es compta | **4,2 GB** |
| El que baixes | Un fitxer | Una imatge de 5,2 GB en disc |
| Primera arrencada | Segons | **3 minuts** |

!!! warning "Llegeix bé aquesta taula"
    És **una** mesura, amb el servidor buit i la configuració de fàbrica de GitLab en contenidor. GitLab porta moltes més coses a dins, i es pot retallar. Diu si et cabrà a la màquina virtual, no quin és millor.

GitLab demana 8 processadors virtuals i **16 GB** com a base per a un sol servidor, i 8 GB com a mínim quan es va just.

## La taula

| | GitHub | GitLab | Forgejo |
| --- | --- | --- | --- |
| **On viu** | Als seus servidors | Als seus o als teus | Als teus, o a Codeberg si el projecte és lliure |
| **Codi del programa** | Tancat | Edició CE oberta (MIT), la resta de pagament | Lliure (GPL) |
| **Qui hi ha darrere** | Microsoft | GitLab Inc., una empresa | Codeberg e.V., associació sense ànim de lucre |
| **Automatització** | Actions | CI/CD propi, molt complet | Actions, semblant a GitHub però no idèntic |
| **Revisió obligatòria gratuïta** | Només en repositoris públics | No, és Premium | Sí |
| **Detecció de secrets** | Gratuïta en públics | Bàsica al CI; bloquejar en pujar és del pla més car | No en porta: afegeix gitleaks |
| **Límit gratuït que notaràs** | Funcions retallades en privats | 5 persones per grup privat a gitlab.com | El que aguanti la teva màquina |
| **Qui actualitza** | Ells | Ells o tu | **Tu** |

Els plans i preus canvien: comprova-ho abans de decidir. Dades del 26/12/2026.

## Quina triaries?

| Situació | Proposta | Per què |
| --- | --- | --- |
| Els apunts públics d'un professor | GitHub | Web, proves i visibilitat sense mantenir res |
| Els guions interns d'una empresa de 15 persones | Forgejo | Cap en una màquina petita i el codi no surt de casa |
| Una empresa de 200 que vol traçar de la incidència al desplegament | GitLab | Tot integrat, i algú que se n'ocupi |
| Ningú no té temps d'actualitzar servidors | Un servei gestionat | Un servidor propi abandonat és **pitjor** que un d'altri ben portat |

!!! tip "Marxar també compta"
    El codi se'n va amb un `git clone --mirror`. Les incidències, les revisions, els permisos i els workflows, no tan fàcilment. Abans d'entrar en un lloc, mira com se'n surt.

## Demostració de GitLab (docent)

Amb 8 GB lliures. No cal que cada alumne se'n munti un.

```bash
docker run -d --name gitlab --shm-size 256m -p 127.0.0.1:8080:80 gitlab/gitlab-ce:latest
docker logs -f gitlab                                             # paciència: uns minuts
docker exec gitlab grep Password: /etc/gitlab/initial_root_password
docker stats --no-stream gitlab
docker rm -f gitlab                                               # en acabar
```

Compara amb Forgejo: crear un projecte, protegir `main`, obrir una proposta. Busca on s'exigeixen les aprovacions.

## Activitat

Una empresa inventada de 40 persones té el codi en un compte **personal** de GitHub d'algú que plega a final de mes. En grups de tres, en una pàgina:

1. Quins riscos té avui? Ordena'ls.
2. Quina plataforma proposes, i quina has descartat? Per què?
3. Què es fa **aquesta setmana**, abans de migrar res?
4. Qui la mantindrà, i quantes hores al mes?

??? success "Què ha de sortir a la resposta 3"
    Passar els repositoris a una organització amb dos propietaris, fer un `git clone --mirror` de cada un, i treure i canviar les claus i els tokens que va crear aquesta persona. La migració ja vindrà.
