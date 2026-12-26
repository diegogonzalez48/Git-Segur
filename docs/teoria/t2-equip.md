# T2 · Molta gent alhora

!!! abstract "En 1 minut"
    Cadascú treballa en una **branca**, una línia pròpia que no molesta ningú. Quan acaba, fa una **proposta**. Algú altre la mira i, si està bé, s'ajunta amb la bona. Si dues persones han tocat la mateixa frase, la màquina no tria: **pregunta**.

## Un exemple de cada dia: la cuina d'un restaurant

En una cuina, cadascú té la seva estació. Ningú no prova una salsa nova directament al plat del client: la prepara a part, el cap la tasta i, si convenç, entra a la carta.

La Laia ho feia al revés: sis persones amb la mateixa cullera a la mateixa olla.

## Branques

Una branca és una **còpia de treball amb nom**. L'Omar n'obre una que es diu `entrevista-fornera` i hi escriu tres dies. La versió bona, `main`, no es mou. Si l'entrevista no surt bé, es llença la branca i no ha passat res.

## Propostes i revisió

Quan acaba, l'Omar **proposa** que la seva feina entri a la bona. La proposta ensenya **només què canvia**. La Laia hi troba un telèfon mal escrit, ho comenta, l'Omar ho corregeix i entra.

Per a què serveix que ho miri algú altre?

- **Errors**: qui ho ha escrit ja no els veu.
- **Coneixement**: dues persones saben com funciona.
- **Seguretat**: si algú roba el compte de l'Omar, encara necessita la Laia.

!!! warning "Una revisió de tràmit és pitjor que cap"
    Si tothom aprova sense mirar, hi ha la sensació de control i cap control. Propostes petites, i temps reservat per mirar-les.

??? info "Per anar més enllà: quatre ulls, i com se salten"
    El **principi dels quatre ulls** ve de la banca: cap persona sola pot fer una operació crítica. En un repositori s'aplica amb branques protegides. Les maneres habituals de saltar-lo:

    - Aprovar i **després** afegir commits a la proposta, si les aprovacions no caduquen.
    - Ser administrador i estar exempt de la norma.
    - Fer servir un segon compte, o un robot amb permís per aprovar.
    - Canviar el fitxer d'automatització, que s'executa **abans** de la revisió.
    - Una proposta de quatre mil línies el divendres a la tarda.

    Les tres primeres tenen solució tècnica. L'última, no.

## Quan xoquen

L'Omar escriu «la festa és a les 18 h». La Laia, a la seva branca, «a les 19 h». En ajuntar-ho, la màquina s'atura i ensenya les dues. Això és un **conflicte**.

No és cap avaria. És una pregunta que **només pot respondre una persona**, i de vegades cal trucar a l'ajuntament. El pitjor que es pot fer és triar a l'atzar perquè el missatge desaparegui.

La manera de tenir-ne pocs és ajuntar sovint. Dues persones que treballen un mes per separat es trobaran amb un mes de xocs.

??? info "Per anar més enllà: la fusió a tres bandes"
    Per ajuntar dues versions, Git busca l'**avantpassat comú** i compara les tres. Si només una branca ha canviat un tros, agafa aquell canvi. Si l'han canviat totes dues de manera diferent, hi ha conflicte.

    Fixa't que compara **text**, no **significat**. Si l'Omar canvia el nom d'un horari a la pàgina 2 i la Laia l'afegeix amb el nom vell a la pàgina 7, no hi ha conflicte i el resultat és incorrecte. Per això, després d'ajuntar, s'ha de tornar a comprovar.

## Desfer sense esborrar

Si una proposta ja acceptada era un error, hi ha dues maneres d'arreglar-ho. Una és **esborrar-la** de la història, com arrencar una pàgina: qui l'havia llegida es queda desorientat. L'altra és **afegir** un canvi que fa el contrari: queda escrit que es va fer i que es va desfer. Quan hi ha més gent, gairebé sempre la segona.

??? question "Preguntes de repàs"
    1. Per a què serveix una branca si treballes sol?
    2. Qui ha de resoldre un conflicte: la màquina, qui ha arribat segon o qui en sap?
    3. La Laia té pressa i vol entrar-hi un canvi seu sense revisió. Què li diries?
    4. Per què ajuntar sovint estalvia problemes?
    5. *(Més difícil)* No hi ha hagut cap conflicte. Vol dir que el resultat és correcte?

    ??? success "Respostes"
        1. Per provar coses sense espatllar la versió bona.
        2. Qui en sap, i si cal, preguntant als dos.
        3. Que la norma val per a tothom, sobretot per a qui té més permisos. Si és urgent de debò, que hi hagi un procediment curt, escrit d'abans.
        4. Perquè les diferències són petites i encara recordes per què les vas fer.
        5. No. Vol dir que no s'han tocat les mateixes línies. El sentit s'ha de comprovar.
