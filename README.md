# Miniprojekti

## Sisältö

- [Johdanto](#johdanto)
- [Tarvitset](#tarvitset)
- [Ohjeistus](#ohjeistus)
- 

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

## Ohjeistus (Linux Debian)

### 1. Asennetaan Git

Jos sinulla ei ole Gittiä järjestelmässäsi asennetaan se ensin.

```
sudo apt update
sudo apt install git
```

### 2. Kloonataan Repository

`git clone ___`






