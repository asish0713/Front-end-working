package com.sona.dev.data

import android.util.Log
import com.google.gson.Gson
import com.google.gson.annotations.SerializedName
import com.sona.dev.model.ToneChipModel
import com.sona.dev.model.PersonaChipModel
import org.json.JSONObject

/**
 * API models for tone and persona data fetching
 */

data class TonePersonaApiResponse(
    @SerializedName("success") val success: Boolean,
    @SerializedName("message") val message: String?,
    @SerializedName("data") val data: TonePersonaData
) {
    companion object {
        fun fromJson(json: JSONObject): TonePersonaApiResponse? {
            return try {
                val gson = Gson()
                val jsonString = json.toString()
                Log.d("TonePersonaApiResponse", "Parsing JSON: $jsonString")
                val result = gson.fromJson(jsonString, TonePersonaApiResponse::class.java)
                Log.d("TonePersonaApiResponse", "Parsing result: ${if (result != null) "success" else "failed"}")
                if (result != null) {
                    Log.d("TonePersonaApiResponse", "Parsed response - success: ${result.success}, message: ${result.message}")
                    Log.d("TonePersonaApiResponse", "Tones count: ${result.data.tones.size}, Personas count: ${result.data.personas.size}")
                }
                result
            } catch (e: Exception) {
                Log.e("TonePersonaApiResponse", "Error parsing JSON", e)
                Log.e("TonePersonaApiResponse", "JSON was: ${json.toString()}")
                null
            }
        }
    }
}

data class TonePersonaData(
    @SerializedName("tones") val tones: List<ToneApiModel>,
    @SerializedName("personas") val personas: List<PersonaApiModel>
)

data class ToneApiModel(
    @SerializedName("id") val id: String,
    @SerializedName("title") val title: String,
    @SerializedName("value") val value: String,
    @SerializedName("category") val category: String?,
    @SerializedName("isDefault") val isDefault: Boolean = false,
    @SerializedName("isDeleted") val isDeleted: Boolean = false,
    @SerializedName("isEnabled") val isEnabled: Boolean = true,
    @SerializedName("deletedAt") val deletedAt: String? = null,
    @SerializedName("createdAt") val createdAt: String? = null,
    @SerializedName("updatedAt") val updatedAt: String? = null
) {
    /**
     * Convert API model to ToneChipModel for keyboard usage
     */
    fun toToneChipModel(position: Int): ToneChipModel {
        return ToneChipModel(
            id = position,
            title = title,
            value = value,
            isSelected = false,
            isEnabled = isEnabled && !isDeleted
        )
    }
}

data class PersonaApiModel(
    @SerializedName("id") val id: String,
    @SerializedName("title") val title: String,
    @SerializedName("value") val value: String,
    @SerializedName("category") val category: String?,
    @SerializedName("isDefault") val isDefault: Boolean = false,
    @SerializedName("isDeleted") val isDeleted: Boolean = false,
    @SerializedName("isEnabled") val isEnabled: Boolean = true,
    @SerializedName("deletedAt") val deletedAt: String? = null,
    @SerializedName("createdAt") val createdAt: String? = null,
    @SerializedName("updatedAt") val updatedAt: String? = null
) {
    /**
     * Convert API model to PersonaChipModel for keyboard usage
     */
    fun toPersonaChipModel(position: Int): PersonaChipModel {
        return PersonaChipModel(
            id = position,
            title = title,
            value = value,
            isSelected = false,
            isEnabled = isEnabled && !isDeleted
        )
    }
}

/**
 * Extension functions for converting API models to chip models
 */

/**
 * Convert list of ToneApiModel to ToneChipModel list
 */
fun List<ToneApiModel>.toToneChipModels(): List<ToneChipModel> {
    return this.filter { !it.isDeleted && it.isEnabled }
        .mapIndexed { index, toneApiModel ->
            toneApiModel.toToneChipModel(index + 1) // Start from 1 for UI display
        }
}

/**
 * Convert list of PersonaApiModel to PersonaChipModel list
 */
fun List<PersonaApiModel>.toPersonaChipModels(): List<PersonaChipModel> {
    return this.filter { !it.isDeleted && it.isEnabled }
        .mapIndexed { index, personaApiModel ->
            personaApiModel.toPersonaChipModel(index + 1) // Start from 1 for UI display
        }
}

