package com.example.vtys

import android.view.LayoutInflater
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import androidx.recyclerview.widget.RecyclerView

class StokAdapter(
    private val stokListesi: List<StokModel>,
    private val onItemClick: (StokModel) -> Unit // Karta tıklama olayı
) : RecyclerView.Adapter<StokAdapter.StokViewHolder>() {

    override fun onCreateViewHolder(parent: ViewGroup, viewType: Int): StokViewHolder {
        val view = LayoutInflater.from(parent.context).inflate(R.layout.item_stok, parent, false)
        return StokViewHolder(view)
    }

    override fun getItemCount(): Int = stokListesi.size

    override fun onBindViewHolder(holder: StokViewHolder, position: Int) {
        val mevcutStok = stokListesi[position]
        holder.tvModel.text = mevcutStok.Model
        holder.tvKategori.text = mevcutStok.Kategori
        holder.tvFiyat.text = "Fiyat: ${mevcutStok.Fiyat} TL"
        holder.tvStok.text = "Stok: ${mevcutStok.Stok} Adet"

        // Karta tıklandığında MainActivity'deki satma işlemini tetikliyoruz
        holder.itemView.setOnClickListener {
            onItemClick(mevcutStok)
        }
    }

    class StokViewHolder(itemView: View) : RecyclerView.ViewHolder(itemView) {
        val tvModel: TextView = itemView.findViewById(R.id.tvModel)
        val tvKategori: TextView = itemView.findViewById(R.id.tvKategori)
        val tvFiyat: TextView = itemView.findViewById(R.id.tvFiyat)
        val tvStok: TextView = itemView.findViewById(R.id.tvStok)
    }


    // Arama yapıldığında listeyi güncelleyecek fonksiyon(yapay zekadan yardım alındı)
    fun listeyiGuncelle(yeniListe: List<StokModel>) {
        (stokListesi as ArrayList).clear()
        (stokListesi as ArrayList).addAll(yeniListe)
        notifyDataSetChanged() // Ekranı yenile
    }
}