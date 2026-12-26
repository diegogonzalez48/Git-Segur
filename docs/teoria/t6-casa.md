# T6 · De qui és la casa

!!! abstract "En 1 minut"
    Pots viure de lloguer en un servei gran o tenir casa pròpia. De lloguer, t'arreglen la teulada i les normes les posen ells. A casa manes tu, i si hi ha goteres a la nit, **ets tu qui puja**. Les dues coses poden ser bones. La dolenta és una casa pròpia que ningú no cuida.

## Un exemple de cada dia: llogar o comprar

La Laia dubta. Pot obrir un compte en un servei d'Internet i començar en cinc minuts, o demanar a en Biel, que hi entén, que munti un servidor al casal.

| | De lloguer (GitHub, GitLab.com) | Casa pròpia (Forgejo, GitLab CE) |
| --- | --- | --- |
| Començar | Cinc minuts | Una tarda |
| Actualitzar | Ells | En Biel |
| Si cau | Esperar | En Biel |
| Qui pot veure les dades | El servei, segons les condicions | Qui tingui la clau de l'armari |
| Si canvien les normes o el preu | T'hi adaptes o marxes | Decideixes tu |
| Si en Biel se'n va del barri | Res | **Un problema** |

L'última fila és la que ningú no escriu.

## Què és «lliure»

Que el programa sigui lliure vol dir que el pots fer servir, estudiar, modificar i compartir. No vol dir que mantenir-lo sigui gratis: algú hi posa hores.

I un projecte lliure **també** té persones al darrere, amb les seves decisions. Forgejo va néixer perquè part de la comunitat de Gitea no veia clar que una empresa en controlés el nom. Poder fer una altra versió i marxar és una de les garanties que dona aquesta llicència.

??? info "Per anar més enllà: llicències del que hi guardes"
    Compte de no confondre la llicència del **servidor** amb la del **teu** projecte. Un repositori públic **sense** llicència no és de lliure ús: es pot mirar, però per defecte tots els drets són teus.

    | Família | Exemple | En una frase |
    | --- | --- | --- |
    | Permissiva | MIT, Apache 2.0 | Fes-ne el que vulguis i conserva l'avís |
    | Recíproca (*copyleft*) | GPL, AGPL | Si distribueixes una versió teva, comparteix-la igual |
    | Continguts | Creative Commons | Per a textos i imatges, no per a programes |

    Si l'has escrit treballant per a una empresa, segurament els drets són de l'empresa. Pregunta abans de publicar. Això és orientació, no assessorament legal.

## Públic no vol dir de tothom, ni per sempre

Quan una cosa és pública, algú ja en pot tenir una còpia. Fer-la privada després tanca la porta, no recull el que ha sortit. Abans de publicar un projecte que era privat, mira **tota la història**, no només els fitxers d'avui: és la lliçó de la [T4](t4-secrets.md).

I hi ha dades que no s'hi han de posar mai: llistes de persones, notes, historials. Als serveis d'Internet, a més, pot haver-hi transferències fora de la Unió Europea. Si és per a una escola o una empresa, ho ha de validar qui porta la protecció de dades.

!!! info "I els alumnes?"
    GitHub demana tenir 13 anys o més per obrir un compte. En un centre, a banda de l'edat, cal mirar quines eines té autoritzades el Departament o el centre. Un servidor propi evita obrir comptes personals en un servei extern, però llavors el responsable de les dades és el centre.

??? info "Per anar més enllà: el que demana la normativa"
    - **RGPD**: els noms i correus dels commits són dades personals. I la història no es pot rectificar fàcilment: convé pensar-hi abans.
    - **ENS i NIS2**: demanen control de canvis, control d'accés, registre i seguretat de la cadena de subministrament. Un repositori amb branques protegides, revisió i registres és una bona evidència. NIS2 encara no s'ha transposat a Espanya a finals de 2026.
    - **CRA** (Reglament europeu de ciberresiliència): qui **posa al mercat** productes digitals ha de gestionar-ne les vulnerabilitats. Tenir la història i saber quines peces porta cada versió deixa de ser opcional.

## El dia de marxar

Abans d'entrar en un lloc, pregunta com se'n surt.

- **El codi** se'n va fàcilment, amb tota la història. És el gran avantatge de Git.
- **Les converses**, les revisions, els permisos i els robots, no tant.
- **El compte** ha de ser del casal, no d'en Biel. Si és seu, el dia que marxi se n'anirà tot amb ell.

??? question "Preguntes de repàs"
    1. Digues un avantatge i un inconvenient de cada opció per al casal.
    2. Què vol dir que en Biel sigui un punt únic de fallada?
    3. Un projecte públic sense llicència: el puc copiar al meu?
    4. Per què s'ha de mirar la història abans de fer públic un projecte?
    5. *(Més difícil)* L'empresa vol servidor propi «per seguretat», però ningú no té hores per mantenir-lo. Què recomanes?

    ??? success "Respostes"
        1. De lloguer: senzill, però dependre de les seves normes. Pròpia: control, però cal mantenir-la.
        2. Que si ell no hi és, ningú no pot actualitzar, reparar ni entrar.
        3. No, per defecte. Demana permís o que hi posin una llicència.
        4. Perquè hi pot haver contrasenyes o dades que ja no es veuen als fitxers d'avui.
        5. Un servei gestionat, ben configurat i amb més d'un administrador. Un servidor propi sense actualitzar és menys segur que un d'altri ben portat. O bé assignar-hi hores i una segona persona, i llavors sí.
