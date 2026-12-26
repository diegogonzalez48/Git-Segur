# T4 · El que no s'oblida

!!! abstract "En 1 minut"
    Un sistema fet per **no perdre res** tampoc no perd les contrasenyes. Esborrar-la avui no la treu de la foto d'ahir, i cada persona en té una còpia. L'única sortida de veritat és **canviar el pany**.

## Un exemple de cada dia: la clau a la foto

Penges a Internet una foto de casa. Al cap d'una hora veus que al moble hi ha la clau, amb les dents ben visibles. Treus la foto. Et quedes tranquil?

No. Algú l'ha pogut desar, i amb la foto es pot fer una còpia de la clau. El que has de fer no és buscar qui la té: és **canviar el pany**. Després, si vols, busques la foto.

## Què li va passar a la Laia

L'Omar va deixar en un fitxer la contrasenya del web de la revista. L'endemà ho va veure i la va treure. A la carpeta, efectivament, ja no hi era.

Però la història és una col·lecció de fotos. A la d'ahir, la contrasenya hi és:

| On | Hi és encara? |
| --- | --- |
| La carpeta d'avui | No |
| La història | **Sí** |
| Els ordinadors dels altres cinc | **Sí** |
| La còpia de seguretat d'aquella nit | **Sí** |
| Un robot que mirava, si el projecte era públic | **Qui sap** |

## L'ordre correcte

1. **Canvia el pany.** Contrasenya nova, ara mateix.
2. **Mira si hi ha entrat algú.** Els registres del web de la revista ho diuen.
3. **Avisa** qui ho hagi de saber.
4. **Decideix** si val la pena netejar la història.

Gairebé tothom comença pel 4, perquè és el que fa vergonya. I mentre neteja, la porta és oberta.

!!! tip "Que avisar surti a compte"
    Si l'Omar es pensa que l'escridassaran, ho amagarà. Un equip on algú pot dir «he pujat una contrasenya» i rep un «gràcies per avisar» és més segur que un amb la millor eina del mercat.

??? info "Per anar més enllà: reescriure la història"
    Es pot generar una història nova sense el secret. Com que cada número depèn del contingut anterior, **canvien tots els números posteriors**: és una altra història. Conseqüències:

    - Totes les còpies existents queden desfasades. Si una d'antiga es torna a pujar, el secret **torna**.
    - Les signatures dels commits reescrits es perden.
    - El servidor conserva un temps els objectes antics, accessibles si se'n sap el número. En un servei d'altri, només els pot purgar qui l'administra.
    - Les bifurcacions (*forks*) no s'hi veuen afectades.

    Quan té sentit: quan allò filtrat **no es pot anul·lar**. Un DNI no es canvia com una contrasenya.

## Abans que passi

- Les contrasenyes viuen en un **altre lloc**: un gestor, o un magatzem de secrets.
- Al projecte hi ha un fitxer d'**exemple**, amb els noms i sense els valors.
- Una eina mira cada canvi **abans** de desar-lo. No els troba tots, i ajuda molt.
- Els tokens **caduquen**. El que es va filtrar fa tres anys ja no hauria d'obrir res.

??? info "Per anar més enllà: per què els robots no els troben tots"
    Els cercadors combinen **patrons** (un token de GitHub comença per `ghp_`) i **entropia**: com de desordenat és un text. `7Kq2…xZ9` crida l'atenció; `estiu2026`, gens, i és una contrasenya igual de real. Per l'altra banda, un número de sèrie sembla un secret i no ho és.

    Per això alguns proveïdors posen un prefix reconeixible als seus tokens: perquè trobar-los sigui fàcil. I alguns serveis, si el troben publicat, l'**anul·len sols**.

## Dades personals

La llista de subscriptors de la revista, amb adreces, també va acabar a la carpeta. No és una contrasenya i no es pot canviar. Si surt de qui l'ha de veure, pot ser una **violació de dades personals**: cal valorar-ne el risc i, segons el cas, avisar l'autoritat en 72 hores. Ho expliquem a la T6 de [Còpies segures](https://diegogonzalez48.github.io/Copies-Segures/teoria/t6-persones/).

??? question "Preguntes de repàs"
    1. Per què treure la contrasenya del fitxer no n'hi ha prou?
    2. Què es fa primer?
    3. Un company diu: «el projecte és privat, no passa res». Què li respons?
    4. Quina diferència hi ha entre filtrar una contrasenya i filtrar un DNI?
    5. *(Més difícil)* Han netejat la història i el servidor. Una setmana després, la contrasenya hi torna a ser. Com pot ser?

    ??? success "Respostes"
        1. Perquè continua a la història i a les còpies dels altres.
        2. Canviar-la.
        3. Que la tenen tots els que hi treballen, els seus ordinadors i les còpies; i que els projectes canvien de mans i de visibilitat.
        4. La contrasenya es pot anul·lar i deixa de valer. El DNI, no: allà sí que cal netejar, i potser notificar.
        5. Algú ha tornat a pujar des d'una còpia antiga. Calia que tothom tornés a baixar el projecte.
