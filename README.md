# Salt firewall project

## Tekijät 

Tiia Talikka & Henri Lamppu

## Sisältö

- [Johdanto](#johdanto)
- [Demovideo](#demovideo)
- [Tarvitset](#tarvitset)
- [Ohjeistus](#ohjeistus)
- [Testaus ja Lopputulos](#testaus ja lopputulos)

## Demovideo

Link: [Demo](https://video.haaga-helia.fi/media/miniprojekti/0_5z0cvixy)

## Rakenne

<img width="226" height="161" alt="image" src="https://github.com/user-attachments/assets/2416aa14-ab43-48c8-a95e-b01dd087d20b" />


## Johdanto

Teimme järjestelmän, joka määrittää Linux-palvelimen palomuurin automaattisesti saltilla. 

Palomuurina käytämmme nftablesia, joka on Linuxin palomuurisääntöjen hallintaan tarkoitettu työkalu.

Saltin tehtävänä on asentaa nftables, määrittää palomuurisäännöt ja huolehtia siitä, että palomuuri pysyy halutussa tilassa myös uudelleenkäynnistyksen jälkeen.

Projekti tulee tekemään seuraavat asiat:

- Asentaa nftables palomuuriohjelman

- Sallii SSH-yhteydet

- Sallii HTTP- ja HTTPS-yhteydet

- Estää muut sisääntulevat yhteydet

- Sallii ulospäin lähtevät yhteydet

- Ottaa palomuurin käyttöön

- Tarkistaa, että asetukset ovat oikein

- Korjaa puuttuvat asetukset, jos joku muuttaa niitä käsin

### Miten koko järjeslmä toimii?

Salt Master: hallitsee määrityksiä

Salt Minion: suorittaa määritykset

Nftables: varsinainen palomuuriohjelma, jonka asetuksia hallitaan

Kun suoritetaan salt-komento, master käsittelee määritykset ja paikallinen minion toteuttaa ne.

## Tarvitset

| Tarvitaan | Lisätietoja |
|---|---|
| Hallintajärjestelmä | Ansible installed (e.g. Debian) |
| Kohdepalvelin | Debian |
| Verkko |  |
| Käyttöoikeudet | SSH avain todennus |

Tätä pitää muokata tai poistaa tai jotain näytti vaa nii kivalle ni lisäsin

## Ohjeistus (Linux Debian)

### 1. Asennetaan tarvittavat perusohjelmat

```
sudo apt update
sudo apt install git nftables curl gnupg -y
```



### 2. Lisätään salt liittyvät asiat

Lisää saltin pakettivaraston allekirjoitusavain

```
sudo mkdir -p /etc/apt/keyrings
curl -fsSL
https://packages.broadcom.com/artifactory/api/security/keypair/SaltProjectKey/public
| sudo gpg --dearmor -o /etc/apt/keyrings/salt-archive-keyring.pgp
```
Lisätään saltin pakettivarasto

```
curl -fsSL h,ps://github.com/saltstack/salt-install-
guide/releases/latest/download/salt.sources | sudo tee /etc/apt/sources.list.d/salt.sources
```

Päivitä pakettivarastot

`sudo apt update`

Asenna master ja minion

`sudo apt install salt-master salt-minion -y`

Tarkistetaan molempien palveluiden olevan käynnissä

```
sudo systemctl enable –now salt-master
sudo systemctl enable –now salt-minion

```
```
sudo systemctl status salt-master
sudo systemctl status salt-minion
```
Molemmissa pitäisi lukea active (running) tai active (exited)

Yhdistetään salt master ja minion asetustiedostoon

`sudo nano /etc/salt/minion`

Tiedoston loppuun uudet rivit

```
Master: 127.0.0.1
Id: firewall-minion
```
Käynnistetään minion uudelleen

`sudo systemctl restart salt-minion`

Tarkistetaan vielä masterilla onko minion lähettänyt avaimensa

`sudo salt-key -L`

Hyväksy avain

`sudo salt-kay -A`

Testaa yhteys

`sudo salt ’*’ test.ping`

Toivottu tulos

```
Firewall-minion:
       True
```

### 3. Kloonataan Repository

`git clone git@github.com:talikkatiia/h6miniprojekti.git`

## Testaus ja lopputulos

Testaus on demovideossa, mutta tässä vielä komennot

Tarkista. että Salt löytää projektin

`sudo salt-call --local --file-root="$(pwd)" state.show_top`

Suorita Salt

`sudo salt-call --local --file-root="$(pwd)" state.apply`

Tarkista nftables-palvelun tila

`sudo systemctl status nftables`

Näytä palomuurisäännöt

`sudo nft list ruleset`

Saltin onnistunut suoritus

<img width="622" height="505" alt="image" src="https://github.com/user-attachments/assets/074092e6-2d09-4b0b-9cd8-d5ff859f9a7d" />

Palomuurin tila

<img width="646" height="70" alt="image" src="https://github.com/user-attachments/assets/94b53211-d7e7-4ec4-96a1-3fa400f87e67" />

Palomuurin säännöt

<img width="535" height="282" alt="image" src="https://github.com/user-attachments/assets/35eb0daa-76d3-42ff-9ae0-0587c1c41021" />











