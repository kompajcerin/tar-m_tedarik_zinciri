// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract TarimTedarikZinciri {

    struct Urun {
        string urunID;
        string urunAdi;
        address uretici;
        string uretimTarihi;
        string konum;
        int sicaklik;
        string durum;
    }

    mapping(string => Urun) public urunler;

    event UrunEklendi(string urunID, string urunAdi, address indexed uretici);
    event UrunGuncellendi(string urunID, string yeniKonum, int yeniSicaklik, string yeniDurum);

    function urunEkle(
        string memory _urunID,
        string memory _urunAdi,
        string memory _uretimTarihi,
        string memory _konum,
        int _sicaklik,
        string memory _durum
    ) public {
        require(bytes(urunler[_urunID].urunID).length == 0, "Bu urunID zaten kullaniliyor.");
        urunler[_urunID] = Urun(_urunID, _urunAdi, msg.sender, _uretimTarihi, _konum, _sicaklik, _durum);
        emit UrunEklendi(_urunID, _urunAdi, msg.sender);
    }

    function urunGuncelle(
        string memory _urunID,
        string memory _yeniKonum,
        int _yeniSicaklik,
        string memory _yeniDurum
    ) public {
        require(bytes(urunler[_urunID].urunID).length != 0, "Bu urunID mevcut degil.");
        require(msg.sender == urunler[_urunID].uretici, "Sadece urunun ureticisi guncelleyebilir.");
        
        urunler[_urunID].konum = _yeniKonum;
        urunler[_urunID].sicaklik = _yeniSicaklik;
        urunler[_urunID].durum = _yeniDurum;

        emit UrunGuncellendi(_urunID, _yeniKonum, _yeniSicaklik, _yeniDurum);
    }

    function urunGetir(string memory _urunID) public view returns (
        string memory,
        string memory,
        address,
        string memory,
        string memory,
        int,
        string memory
    ) {
        Urun memory u = urunler[_urunID];
        return (u.urunID, u.urunAdi, u.uretici, u.uretimTarihi, u.konum, u.sicaklik, u.durum);
    }
}
