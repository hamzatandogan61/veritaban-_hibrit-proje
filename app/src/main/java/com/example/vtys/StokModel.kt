package com.example.vtys

// API'den gelen JSON verisindeki isimlerle BİREBİR aynı olmalıdır.
data class StokModel(
    val UrunID: Int,
    val Kategori: String,
    val Model: String,
    val Fiyat: Double,
    val Stok: Int
)
data class SatisIstekModel(
    val urun_id: Int,
    val musteri_id: Int,
    val personel_id: Int,
    val adet: Int
)