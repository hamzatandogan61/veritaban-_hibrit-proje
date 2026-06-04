package com.example.vtys

import retrofit2.Response
import retrofit2.http.GET
import retrofit2.http.Body
import retrofit2.http.POST
interface ApiService {

    // Python API'deki /stoklar adresine GET isteği atıyoruz
    @GET("/stoklar")
    suspend fun getStoklar(): Response<List<StokModel>>

    @POST("/satis-yap")
    suspend fun satisYap(@Body satisVerisi: SatisIstekModel): Response<Void>


}
