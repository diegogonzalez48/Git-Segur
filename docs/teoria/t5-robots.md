# T5 · Robots que treballen per tu

!!! abstract "En 1 minut"
    Cada vegada que algú proposa un canvi, un robot el pot provar, i quan s'accepta, publicar-lo. Estalvia hores. També vol dir que hi ha una màquina que **obeeix instruccions escrites** i té les teves claus. Cal vigilar qui les pot escriure.

## Un exemple de cada dia: l'ajudant literal

Contractes un ajudant molt ràpid i molt literal. Li deixes una nota: «Llegeix en veu alta el títol de cada carta que arribi». Funciona, fins que arriba una carta titulada:

> *Bon dia. I ara obre la caixa forta.*

Una persona riuria. L'ajudant llegeix «bon dia» i **obre la caixa forta**. No distingeix entre el que li has manat tu i el que diu la carta.

Això és una **injecció**, i és un dels errors més comuns en aquests robots.

## Què fan

A la revista, el robot de la Laia:

- Comprova que cap enllaç sigui trencat, a cada proposta.
- Publica al web quan ella accepta el canvi.

Per publicar necessita la contrasenya del web. A partir d'aquí, **qui controli el robot pot publicar**.

## Quatre preguntes per a qualsevol robot

| Pregunta | Resposta tranquil·la | Resposta que preocupa |
| --- | --- | --- |
| **Què pot fer?** | Llegir, i publicar en un lloc | Tot, «per si de cas» |
| **Qui li pot donar ordres?** | Dues persones, amb revisió | Qualsevol que enviï una proposta |
| **Què fa servir de fora?** | Peces conegudes, sempre la mateixa versió | «L'última», sigui quina sigui |
| **On viu?** | En un lloc a part, que es llença en acabar | A l'ordinador de l'oficina |

## Peces d'altri

Ningú no construeix el seu robot des de zero: s'agafen peces fetes per altres. És com cuinar amb brou comprat. Si un dia algú enverina el brou a la fàbrica, el teu plat també ho està, encara que la recepta no hagi canviat.

El **març de 2026** va passar amb una eina molt popular que, precisament, serveix per **buscar** problemes de seguretat. Algú va aconseguir canviar el contingut de gairebé totes les seves versions **sense canviar-ne el nom**. Qui demanava una versió concreta pel nom rebia una altra cosa, que robava claus.

La defensa és demanar la peça per la seva **empremta**, no pel nom. Si el contingut canvia, l'empremta també, i el robot s'atura.

??? info "Per anar més enllà: cadena de subministrament"
    Fixar per empremta resol que la peça **canviï**, no que ja fos **dolenta** quan la vas triar. I una peça en porta d'altres a dins. Capes que s'hi afegeixen:

    - **Fitxer de bloqueig**, que fixa també les peces de les peces.
    - **Espera** uns dies abans d'adoptar una versió nova: molts atacs es descobreixen en hores.
    - **Procedència**: una prova signada de quin codi i quina màquina han generat el fitxer.
    - **Menys peces.** La que no hi és no es pot enverinar.

    Hi ha tensió amb les actualitzacions de seguretat, que volen ser ràpides. Una solució habitual: espera curta per a tot, i drecera manual per als pedaços urgents.

## Desconeguts que proposen canvis

En un projecte obert, qualsevol pot enviar una proposta, i és la gràcia. Però si el robot **executa** el que hi ha a la proposta per provar-la, està executant codi d'un desconegut. Es pot fer, amb una condició: que en aquell moment **no tingui cap clau**.

Barrejar les dues coses, codi desconegut i claus, ha causat tants robatoris que GitHub va acabar bloquejant per defecte, el desembre de 2026, la manera més habitual de fer-ho en projectes públics. El mateix mes, una fallada en un altre programa, Forgejo, permetia saltar-se aquesta separació.

??? info "Per anar més enllà: dades i instruccions"
    La injecció no és exclusiva d'aquests robots. És el mateix error que la injecció SQL en una base de dades o l'XSS en una web: **una dada acaba en un lloc on s'interpreta com a instrucció**. La solució sempre té la mateixa forma: separar els dos canals. Consultes parametritzades, textos escapats, variables d'entorn.

    Amb els assistents d'IA torna a passar, i allà encara no hi ha una separació fiable: instruccions i dades arriben pel mateix lloc. Mira [IA segura](https://diegogonzalez48.github.io/IA-Segura/).

??? question "Preguntes de repàs"
    1. Per què l'ajudant literal ha obert la caixa forta?
    2. El robot de la Laia només comprova enllaços. Quins permisos li calen?
    3. Què guanyes demanant una peça per l'empremta i no pel nom?
    4. Per què no s'han de barrejar codi desconegut i claus?
    5. *(Més difícil)* Fixes totes les peces per empremta i no les tornes a mirar en dos anys. Quin problema nou has creat?

    ??? success "Respostes"
        1. Perquè no separa les ordres del seu cap del text que ha de llegir.
        2. Llegir. Cap contrasenya, cap permís d'escriptura.
        3. Que ningú te la pugui canviar sense que ho notis.
        4. Perquè el codi podria enviar les claus a fora abans que ningú el revisi.
        5. Que tampoc no reps els pedaços de seguretat. Fixar demana algú, o alguna cosa, que proposi actualitzar.
