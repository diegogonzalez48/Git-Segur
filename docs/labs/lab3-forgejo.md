# Lab 3 · git01, i si crema

| Camp | Valor |
| --- | --- |
| **Objectiu** | Muntar un servidor de Git tancat, perdre'l i recuperar-lo |
| **Lliçons** | L3, L4 i L7 |
| **Durada** | 1 h 30 min |
| **Cal** | `git01` (Ubuntu Server 26.04, 1 GB, 10.10.10.70), amb instantània feta |

## 1. Instal·la

A `git01`:

```bash
git clone https://github.com/diegogonzalez48/Git-Segur.git && cd Git-Segur
sudo exemples/lab3-forgejo/installa.sh
sudo exemples/lab3-forgejo/usuari.sh gitadmin gitadmin@empresa.lab --admin
sudo exemples/lab3-forgejo/usuari.sh nora nora@empresa.lab
sudo exemples/lab3-forgejo/usuari.sh pau pau@empresa.lab
```

La contrasenya surt **una vegada**. Al teu equip, apunta `10.10.10.70 git01.empresa.lab` al fitxer *hosts* i entra a `https://git01.empresa.lab:3000/`. El navegador avisa pel certificat: compara'n l'empremta abans d'acceptar-lo.

```bash
openssl x509 -in /etc/forgejo/tls.crt -noout -fingerprint -sha256
```

## 2. Comprova que està tancat

Escriu què esperes i després prova-ho:

| Prova | Esperes | Surt |
| --- | --- | --- |
| Obrir `/explore/repos` sense entrar | | |
| Crear un compte des del web | | |
| La Nora crea `web`. En Pau en coneix l'adreça i l'obre | | |
| `ssh -p 2222 git@git01.empresa.lab` amb la clau de la Nora | | |

??? success "El que surt a les proves"
    Redirecció a l'entrada; registre tancat; **404** (ni tan sols diu que existeix); i cap terminal.

## 3. Treballeu-hi

Per parelles, fent de Nora i de Pau:

1. Cadascú hi puja la seva clau SSH ([L4](../l04-identitat.md)).
2. La Nora convida en Pau i protegeix `main` amb una aprovació.
3. La Nora intenta pujar directament a `main`. Desa el missatge.
4. Ho fa amb una proposta. En Pau la revisa i entra.

## 4. La còpia

```bash
sudo forgejo-copia
```

```bash title="exemples/lab3-forgejo/copia.sh"
--8<-- "exemples/lab3-forgejo/copia.sh"
```

Atura el servei uns segons **a propòsit**: la base de dades i els repositoris han de ser del mateix instant. Porta els dos fitxers a **un altre equip**. Si tens `copies01`, fes-ho amb [Còpies segures](https://diegogonzalez48.github.io/Copies-Segures/).

!!! danger "🔒 El que hi ha a dins"
    La clau del certificat, `SECRET_KEY` i tots els repositoris. Sense `SECRET_KEY` no es poden llegir els segons factors ni els secrets desats; amb ella, els pot llegir qualsevol. Guarda-la xifrada.

## 5. Crema

Apunta el commit de `main` i engega el cronòmetre. Torna `git01` a la instantània **neta**: no hi ha Forgejo, ni usuaris, ni res.

```bash
sudo exemples/lab3-forgejo/installa.sh
sudo exemples/lab3-forgejo/restaura.sh forgejo-DATA.tar.zst --substitueix
```

```text
forgejo-20261226-184921.tar.zst: OK
bé   nora/web.git
ok
```

El guió comprova el resum, la integritat de cada repositori i la de la base de dades. **No** comprova que la gent hi pugui treballar: fes-ho tu.

| Comprovació | Bé? |
| --- | --- |
| Mateix commit a `main` | |
| La Nora entra amb la mateixa contrasenya | |
| `git push` funciona **sense** avisar que el servidor ha canviat de clau SSH | |
| `main` continua protegida | |

A les proves automàtiques, instal·lar i restaurar triga **9 segons** amb un repositori petit. El teu temps serà un altre: el que costa és trobar la còpia, saber què fer i comprovar-ho.

## Lliurament

1. La taula del punt 2, amb les prediccions.
2. El missatge del punt 3.3 i què l'ha provocat.
3. El temps de recuperació, desglossat.
4. Has perdut res del que es va fer entre la còpia i el desastre? Com ho sabràs? On podria ser encara?

??? success "Pista per a l'última"
    Als equips de la Nora i d'en Pau. El codi que hi falta es pot tornar a pujar; els comentaris i les incidències, no.
