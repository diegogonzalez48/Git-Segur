# L7 · Un servidor propi

!!! abstract "En 1 minut"
    Forgejo és un sol programa que ocupa poc i fa quasi tot el que fa GitHub. Instal·lar-lo són deu minuts. La feina de veritat és el que ve després: tancar el que ve obert, fer-ne còpies i **actualitzar-lo el mateix dia** quan toca.

## Què és

Un servidor de Git lliure (GPL), mantingut per la comunitat sota l'associació alemanya Codeberg. Va néixer el 2022 com a derivat de Gitea i avui són projectes separats. La versió **15** és LTS, amb suport fins al **15/7/2027**; la següent LTS serà la 19, prevista per a l'abril de 2027.

## El que ve obert de fàbrica

| Opció | De fàbrica | Aquí | Per què |
| --- | --- | --- | --- |
| `DISABLE_REGISTRATION` | `false` | `true` | Qualsevol que arribi al web s'hi pot fer un compte |
| `REQUIRE_SIGNIN_VIEW` | `false` | `true` | Sense entrar, no es veu res |
| `FORCE_PRIVATE` | `false` | `true` | Mira el quadre de sota |
| `[actions] ENABLED` | `true` | `false` | S'activa quan hi ha un runner aïllat i una raó |
| Algorismes d'SSH | Encara n'hi ha amb SHA-1 | Només els moderns | No cal res d'antic |
| HTTPS | No | Sí | Les contrasenyes viatgen per aquí |

!!! example "La casella que enganya"
    La primera versió d'aquesta configuració tenia `DEFAULT_PRIVATE = private`. Sembla que faci privats tots els repositoris nous. A les proves, un de creat **amb l'API** va sortir **públic**: l'opció només marca la casella del formulari web. El que ho obliga és `FORCE_PRIVATE`. No donis per bona una opció pel nom: **prova-la**.

```ini title="exemples/lab3-forgejo/app.ini"
--8<-- "exemples/lab3-forgejo/app.ini"
```

## Instal·lar

```bash
sudo exemples/lab3-forgejo/installa.sh
sudo exemples/lab3-forgejo/usuari.sh gitadmin gitadmin@empresa.lab --admin
```

??? example "installa.sh"
    ```bash title="exemples/lab3-forgejo/installa.sh"
    --8<-- "exemples/lab3-forgejo/installa.sh"
    ```

El guió compara el programa amb una empremta fixada. Aquesta empremta es va calcular després de verificar la signatura dels autors. En actualitzar, fes-ho tu:

```bash
V=15.0.15; B=https://code.forgejo.org/forgejo/forgejo/releases/download/v$V
curl -fsSLO $B/forgejo-$V-linux-amd64 -O $B/forgejo-$V-linux-amd64.asc
gpg --keyserver hkps://keys.openpgp.org --recv EB114F5E6C0DC2BCDD183550A4B61A2DC5923710
gpg --verify forgejo-$V-linux-amd64.asc forgejo-$V-linux-amd64     # «Good signature»
sha256sum forgejo-$V-linux-amd64
```

Tallafocs, si administres des de la .101:

```bash
sudo ufw default deny incoming
sudo ufw allow from 10.10.10.0/24 to any port 3000,2222 proto tcp
sudo ufw allow from 10.10.10.101 to any port 22 proto tcp
sudo ufw enable
```

El port **2222** és l'SSH de Forgejo: els usuaris de Git no tenen mai un compte al sistema. El 22 és el d'administrar la màquina.

## Què queda per fer a mà

1. Entra amb `gitadmin`, canvia la contrasenya i activa el **segon factor**.
2. Fes servir un compte normal per treballar. L'administrador, només per administrar.
3. Posa-hi el certificat de la vostra CA, si en teniu ([Identitat segura](https://diegogonzalez48.github.io/Identitat-Segura/) i C037).
4. Subscriu-te als [avisos de seguretat](https://forgejo.org/releases/).

## El cas del desembre de 2026

El 22 de desembre, Codeberg va avisar que algú havia fet servir una fallada desconeguda contra el mateix projecte Forgejo. El 23 van sortir la **15.0.15** i la **17.0.5** (CVE-2026-159194, 9,9 sobre 10).

Què permetia, en paraules senzilles: una proposta de canvi podia triar com a «branca de destí» una cosa que no era cap branca. Amb això, un usuari **sense permís d'escriptura** aconseguia que s'executés un workflow seu amb `pull_request_target`, és a dir, **amb els secrets del repositori**. És la regla 4 de la [L6](l06-automatitzar.md), aquesta vegada per un error del servidor.

| Lliçó | Aplicada aquí |
| --- | --- |
| Actualitza el mateix dia | La 15.0.14 tenia sis dies i ja era vulnerable |
| El que no fas servir, apagat | Amb `[actions] ENABLED = false`, aquesta fallada no es podia aprofitar |
| Menys gent amb compte, menys atacants possibles | Registre tancat |
| Si t'ha afectat, canvia els secrets | Actualitzar tanca la porta, no fa tornar el que n'ha sortit |

## Actualitzar

```bash
sudo forgejo-copia
# canvia VERSIO i EMPREMTA a installa.sh, i:
sudo ./installa.sh
```

Dins de la 15, sense por. Per canviar de versió gran, llegeix les notes i prova-ho abans amb una còpia. Tornar enrere vol dir **restaurar**: la base de dades canvia de format.

## Comprova què has après

??? question "Per què Forgejo té un SSH propi en un altre port?"
    Perquè els seus usuaris no siguin usuaris del sistema. Encara que l'intentin fer servir per obtenir un terminal, no n'hi ha cap: a les proves es comprova.

??? question "El servidor és a la xarxa interna. Cal actualitzar-lo de pressa igualment?"
    Sí. La fallada del desembre la podia fer servir qualsevol **amb compte**. A una aula o una empresa, d'aquests n'hi ha molts.
