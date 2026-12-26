# T1 · La història d'un document

!!! abstract "En 1 minut"
    El control de versions guarda una carpeta **i tot el camí que ha fet**. En lloc de cinc fitxers amb noms cada cop més desesperats, n'hi ha un, amb una llista de canvis: qui, quan i per què.

## Un exemple de cada dia: el quadern de bord

Un vaixell no anota només on és. Anota on ha estat, quan ha canviat de rumb i qui ho ha decidit. Si s'acosta a les roques, el capità mira enrere i troba l'hora de l'error.

La carpeta de la Laia només diu on és avui. I amb cinc «finals», ni això.

## Què s'hi guarda

Cada vegada que algú acaba una feina petita, fa una **foto** de tota la carpeta i hi escriu una frase. Aquesta foto es diu *commit*.

| Quan | Qui | Què |
| --- | --- | --- |
| 3 de març, 18:02 | Laia | Afegeix l'entrevista a la fornera |
| 3 de març, 19:40 | Omar | Corregeix l'horari de la festa major |
| 4 de març, 9:15 | Laia | Treu la foto sense permís |

Ara hi ha un sol fitxer, i es pot respondre:

- **Què va canviar** entre dilluns i dimecres?
- **Per què** hem tret aquella foto?
- Com era **abans** que s'espatllés?

## I als ordinadors d'una empresa?

És el mateix, però el «document» és el codi d'una web, la configuració d'un tallafocs o el guió que fa les còpies. El dia que alguna cosa deixa de funcionar, la primera pregunta és sempre **«què ha canviat?»**. Amb història, són deu segons. Sense, és una tarda de trucades.

??? info "Per anar més enllà: fotos, no diferències"
    Molta gent imagina que Git desa les diferències entre versions. En realitat desa **l'estat sencer** de cada fitxer, un sol cop: si no canvia entre dues fotos, totes dues apunten al mateix objecte. Les diferències es calculen quan les demanes. Després, per estalviar espai, comprimeix objectes semblants junts.

    Cada objecte s'identifica pel **resum criptogràfic del seu contingut**, i cada commit inclou el resum de l'anterior. Això forma una cadena: canviar un commit antic canvia el número de tots els posteriors. Per això es nota quan algú reescriu la història… si algú n'havia apuntat el número.

    Git encara fa servir SHA-1 per defecte, amb una variant que detecta els atacs de col·lisió coneguts. La versió 3.0 passarà a SHA-256 als repositoris nous.

## El que no és

- **No és una còpia de seguretat.** Si la carpeta és en un sol ordinador, la història també. I qui la pot escriure la pot fer malbé.
- **No és una carpeta sincronitzada.** Una carpeta al núvol copia cada canvi a l'instant, també els errors, i no pregunta per què.
- **No és per a tot.** Va molt bé amb **text**. Amb vídeos o imatges enormes, pesa i no ensenya què ha canviat.

??? info "Per anar més enllà: distribuït"
    Els sistemes antics tenien la història en un sol servidor. Git és **distribuït**: cada còpia de treball la porta sencera. Avantatges: es treballa sense connexió i, si el servidor es perd, qualsevol còpia recent conserva el codi. Inconvenient: no es pot «retirar» res que ja hagi sortit. En parlem a la [T4](t4-secrets.md).

    Per als fitxers grans existeix **Git LFS**, que desa al repositori un apuntador i el fitxer en un altre magatzem. Compte amb les còpies: cal copiar els dos llocs.

??? question "Preguntes de repàs"
    1. Què guarda un *commit* a més dels fitxers?
    2. Per què «canvis diversos» és un mal missatge?
    3. La Laia té tota la història al portàtil i prou. Li roben. Què ha perdut?
    4. Digues dues coses que una carpeta al núvol no sap respondre i un control de versions, sí.
    5. *(Més difícil)* Algú canvia una paraula en un commit de fa un any. Com es pot notar?

    ??? success "Respostes"
        1. Qui, quan, una explicació i quin era l'estat anterior.
        2. Perquè d'aquí a un any no dirà res a qui busqui un error.
        3. Tot. La història no és una còpia si només és en un lloc.
        4. Per què es va fer un canvi, i quins fitxers van canviar junts per la mateixa raó.
        5. Tots els números posteriors canvien. Qui tingui una còpia anterior, o un número apuntat, veurà que no coincideixen.
