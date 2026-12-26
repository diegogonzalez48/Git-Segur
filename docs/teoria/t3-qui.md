# T3 · Qui ho ha escrit

!!! abstract "En 1 minut"
    A la història hi ha noms, però **el nom l'escriu qui fa el canvi**. És com el remitent d'un sobre: hi pots posar el que vulguis. Per saber de debò qui ha estat, cal una signatura que no es pugui imitar.

## Un exemple de cada dia: el sobre i el segell

Rebs una carta. Al darrere hi diu «Ajuntament». Això ho pot escriure qualsevol. Ara imagina que porta un segell de lacre amb un dibuix que només té l'Ajuntament. Si el segell és sencer, saps dues coses: **ve d'allà** i **ningú no l'ha obert**.

A la història de la revista hi ha noms al darrere de cada sobre. Sense segell.

## Tres portes diferents

És fàcil confondre-les, perquè totes van de «qui ets»:

| Porta | Pregunta | Què s'hi fa servir |
| --- | --- | --- |
| **Entrar al web** | Aquest compte és teu? | Contrasenya i segon factor, o millor una passkey |
| **Pujar canvis** | Aquest ordinador hi pot escriure? | Una clau que viu a l'ordinador |
| **Signar** | Aquest canvi l'has fet tu? | Una clau que posa el segell |

Una pot estar bé i l'altra no. Algú amb permís per pujar pot pujar un canvi **amb el nom de la Laia**, i al web hi sortirà la seva foto.

??? info "Per anar més enllà: autor, *committer* i qui ha pujat"
    Un commit porta **dos** noms: l'autor i qui l'ha aplicat. Tots dos són text lliure. El servidor sap una tercera cosa, **quin compte ha fet la pujada**, i no surt al commit: és als registres del servidor. Quan hi ha un incident, aquests registres són la prova, i no els noms de la història.

    Les signatures poden ser amb GPG, amb claus SSH o amb certificats de curta durada. Verificar-les demana una llista de **de qui em refio**, i mantenir-la quan la gent plega o canvia de clau. Aquesta part, avorrida, és on fallen la majoria de projectes.

## Claus: com la de casa, amb un detall

Una clau d'aquestes té dues meitats. La **pública** es pot donar a tothom: és el pany. La **privada** és la clau i no surt mai del teu ordinador. Si algú te la demana, encara que sigui el tècnic, la resposta és no.

- **Una per ordinador.** Si perds el portàtil, canvies un pany i no tots.
- **Amb frase de pas.** Si te la roben, encara els falta una cosa.

## Contrasenyes per a programes

De vegades no entra una persona sinó un programa: el que publica la revista al web cada nit. Se li dona un **token**, una contrasenya llarga feta per a ell. Tres preguntes abans de crear-ne un:

1. **Què** podrà fer? El mínim. Publicar, no esborrar.
2. **On**? Un projecte, no tots.
3. **Fins quan**? Amb data. Si ningú no se'n recorda, que caduqui sol.

??? info "Per anar més enllà: posseir no és demostrar"
    Un token és un secret **portador**: qui el té, el pot fer servir, des de qualsevol lloc. Una clau SSH o una passkey funcionen diferent: **demostren** que la tens sense enviar-la mai. Si algú escolta la conversa, no se'n pot endur res d'útil.

    Per això la tendència és substituir tokens de llarga durada per credencials que es generen en el moment, valen uns minuts i només des d'un lloc concret (OIDC). El que no existeix no es pot filtrar.

## Què garanteix una signatura

Que ho ha fet **qui té la clau**, i que ningú no ho ha tocat. No garanteix que el canvi sigui bo, ni que a la Laia no li hagin robat l'ordinador obert. Un segell autèntic pot tancar una carta plena de mentides.

??? question "Preguntes de repàs"
    1. Al web, un canvi surt amb la foto de la Laia. És prova que l'ha fet ella?
    2. Quina meitat de la clau es pot enviar per correu?
    3. Per què una clau per ordinador?
    4. El programa que publica la revista té un token amb permís per a tot i sense caducitat. Què canviaries?
    5. *(Més difícil)* Un canvi signat i verificat per l'Omar conté codi maliciós. Digues dues explicacions possibles.

    ??? success "Respostes"
        1. No. La foto surt pel correu que diu el canvi, i això ho escriu qui el fa.
        2. La pública.
        3. Per poder-ne anul·lar una sense tocar les altres, i saber des d'on s'ha entrat.
        4. Només permís per publicar, només en aquell projecte i amb caducitat.
        5. Li han robat la clau o l'ordinador, o l'Omar ha copiat codi d'un altre lloc sense mirar-lo. També podria ser que ho hagi fet volent.
