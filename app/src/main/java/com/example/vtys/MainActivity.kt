package com.example.vtys

import android.os.Bundle
import android.widget.Toast
import androidx.appcompat.app.AlertDialog
import androidx.appcompat.app.AppCompatActivity
import androidx.recyclerview.widget.LinearLayoutManager
import androidx.recyclerview.widget.RecyclerView
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

class MainActivity : AppCompatActivity() {

    private lateinit var recyclerView: RecyclerView
    private lateinit var adapter: StokAdapter
    private var tamListe: ArrayList<StokModel> = arrayListOf()

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_main)

        recyclerView = findViewById(R.id.recyclerViewStoklar)
        recyclerView.layoutManager = LinearLayoutManager(this)

        stoklariGetir()
    }

    private fun stoklariGetir() {
        CoroutineScope(Dispatchers.IO).launch {
            try {
                val response = ApiClient.apiService.getStoklar()
                if (response.isSuccessful && response.body() != null) {
                    val gelenListe = response.body()!!

                    withContext(Dispatchers.Main) {

                        tamListe = ArrayList(gelenListe)


                        adapter = StokAdapter(tamListe) { secilenUrun ->
                            satisDialogGoster(secilenUrun)
                        }
                        recyclerView.adapter = adapter


                        aramaCubugunuAyarla()
                    }
                }
            } catch (e: Exception) {
                withContext(Dispatchers.Main) {
                    Toast.makeText(this@MainActivity, "Bağlantı Hatası", Toast.LENGTH_LONG).show()
                }
            }
        }
    }

    // Tıklanan ürünü satmak için ekrana onay penceresi çıkartıyoruz
    private fun satisDialogGoster(urun: StokModel) {
        val builder = AlertDialog.Builder(this)
        builder.setTitle("Satış Onayı")
        builder.setMessage("${urun.Model} ürününden 1 adet satılsın mı?\nKalan Stok: ${urun.Stok}")

        builder.setPositiveButton("Evet, Sat") { _, _ ->

            satisYap(urun.UrunID, 1, 1, 1)
        }

        builder.setNegativeButton("İptal", null)
        builder.show()
    }

    private fun satisYap(urunId: Int, musteriId: Int, personelId: Int, adet: Int) {
        val satisIstek = SatisIstekModel(urunId, musteriId, personelId, adet)

        CoroutineScope(Dispatchers.IO).launch {
            try {
                val response = ApiClient.apiService.satisYap(satisIstek)
                withContext(Dispatchers.Main) {
                    if (response.isSuccessful) {
                        Toast.makeText(this@MainActivity, "Satış Başarılı!.", Toast.LENGTH_SHORT).show()
                        stoklariGetir() // Satıştan sonra güncel stokları görmek için listeyi otomatik yeniliyoruz
                    } else {
                        Toast.makeText(this@MainActivity, "Hata: Satış yapılamadı.", Toast.LENGTH_SHORT).show()
                    }
                }
            } catch (e: Exception) {
                withContext(Dispatchers.Main) {
                    Toast.makeText(this@MainActivity, "Sunucuya ulaşılamadı.", Toast.LENGTH_SHORT).show()
                }
            }
        }
    }

    private fun aramaCubugunuAyarla() {
        val etArama = findViewById<android.widget.EditText>(R.id.etArama)

        etArama.addTextChangedListener(object : android.text.TextWatcher {
            override fun afterTextChanged(s: android.text.Editable?) {
                val arananKelime = s.toString().lowercase()

                // Model adında veya kategorisinde aranan harfler geçenleri filtrele(yapay zeka kullanıldı)
                val filtrelenmisListe = tamListe.filter {
                    it.Model.lowercase().contains(arananKelime) ||
                            it.Kategori.lowercase().contains(arananKelime)
                }

                adapter.listeyiGuncelle(filtrelenmisListe)
            }

            override fun beforeTextChanged(s: CharSequence?, start: Int, count: Int, after: Int) {}
            override fun onTextChanged(s: CharSequence?, start: Int, before: Int, count: Int) {}
        })
    }
}