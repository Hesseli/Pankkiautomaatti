![Image](https://github.com/user-attachments/assets/be039fa4-2287-44f2-aa9f-6a22617972ed)

# Pankkiautomaatti-projekti ryhmä: L04

## Sisältö

1. Projektin kuvaus
2. Teknologiat
3. Käytetyt työkalut
4. Projektin arkkitehtuuri
5. Asennusohjeet
6. Tekijät


## Projektin kuvaus

Projektissa toteutetaan simuloitu pankkiautomaattijärjestelmä, jossa on käyttöliittymä ja tuki RFID-kortin luvulle.
Projektin tavoitteena oli: 
* Oppia ohjelmistoprojektin tuotantovaiheiden erot sekä merkitys. 
* Oppia suunnittelemaan ja toteuttamaan vaatimusmäärittelyn mukaisen tuotteen käyttäen moderneja kehitystyökaluja.
* Kehittyä C++, JavaScript ohjelmointikielissä.


## Teknologiat

* JavaScript(Node.js): backend
* C++: dynaamiset linkkikirjastot(DLL) ja EXE
* SQL: tietokanta
* QT(C++): käyttöliittymä


## Käytetyt työkalut

* QT Creator 6.9: C++ sovelluksen ja käyttöliittymän kehitys
* Visual Studio Code: JavaScript backendin kehitys
* Git & GitHub: versionhallinta


## Projektin arkkitehtuuri

Pankkiautomaattiohjelmisto koostuu keskeisistä järjestelmätason komponenteista:
* QT Creatorilla tehty käyttöliittymä, joka toimii EXE-komponenttina ja hyödyntää dynaamisia linkki kirjastoja(DLL) sovelluksen eri toiminnallisuuksien toteuttamiseen.
* MySql tietokanta, joka kommunikoi pankkiautomaattisovelluksen kanssa HTTP-protokollaa käyttäen REST API-komponentin avulla. REST-rajapinta toteutetaan JavaScriptillä Express.js-kehyksen avulla Node.js-ympäristössä.  

## Asennusohjeet

* Käytä QT Creator versiota 6.9.
* Poista bank-automat.pro tiedostossa olevat DLL -polut. Esimerkki polusta:
  
![Image](https://github.com/user-attachments/assets/c3672d5d-9188-4164-a1bf-ce05892bcd94)

*  Buildaa DLL tiedostot amountinput, Deposit, PIN_DLL, RFID_DLL, transactionsWindow, transferReceiver, userWindow ja Withdraw uudelleen.
*  Lisää DLL:t uudelleen bank-automat projektiin. 

## Tekijät  

- Antti Lempeä
- Veli-Matti Hakala
- Jesse Aittala
- Akseli Vapaavuori
