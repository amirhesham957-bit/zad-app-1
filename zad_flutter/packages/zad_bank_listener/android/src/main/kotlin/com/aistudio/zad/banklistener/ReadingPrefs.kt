package com.aistudio.zad.banklistener

import android.content.Context
import android.content.pm.ApplicationInfo
import android.os.Bundle
import android.os.Parcelable
import android.provider.Telephony

/**
 * اختيار العميل (بند ٦٠)، على الموبايل بس: التطبيقات المختارة، وعلامة حساب الطفل،
 * وأسامي التطبيقات اللي بعتت إشعار ومااتقراش (من غير أي نص).
 */
internal object ReadingPrefs {
    private const val PREFS = "zad_reading_choice"
    private const val CHOSEN = "chosen"
    private const val CHILD = "child"
    private const val SEEN = "seen"
    private const val MAX_SEEN = 100

    private fun prefs(context: Context) =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    fun chosen(context: Context): Set<String> =
        prefs(context).getStringSet(CHOSEN, emptySet()).orEmpty().toSet()

    fun setChosen(context: Context, packages: Collection<String>) {
        prefs(context).edit().putStringSet(CHOSEN, packages.toSet()).apply()
    }

    fun childAccount(context: Context): Boolean = prefs(context).getBoolean(CHILD, false)

    fun setChildAccount(context: Context, child: Boolean) {
        val edit = prefs(context).edit().putBoolean(CHILD, child)
        if (child) edit.remove(CHOSEN).remove(SEEN)
        edit.apply()
    }

    fun defaultSmsApp(context: Context): String? = try {
        Telephony.Sms.getDefaultSmsPackage(context)
    } catch (e: Exception) {
        null
    }

    /** `{package, label}` لكل تطبيق اتشاف. */
    fun seen(context: Context): List<Map<String, String?>> =
        prefs(context).getStringSet(SEEN, emptySet()).orEmpty().map { row ->
            val parts = row.split('\t', limit = 2)
            mapOf("package" to parts[0], "label" to parts.getOrNull(1)?.takeIf { it.isNotBlank() })
        }

    @Synchronized
    fun rememberSeen(context: Context, packageName: String, extras: Bundle) {
        val old = prefs(context).getStringSet(SEEN, emptySet()).orEmpty()
        if (old.size >= MAX_SEEN || old.any { it.substringBefore('\t') == packageName }) return
        // البلدر بتاع أندرويد بيحط معلومات التطبيق في الإشعار، فالاسم بيتعرف من غير
        // QUERY_ALL_PACKAGES. لو مش موجود الواجهة بتعرض اسم الحزمة.
        val label = try {
            @Suppress("DEPRECATION")
            val info = extras.getParcelable<Parcelable>("android.appInfo") as? ApplicationInfo
            info?.loadLabel(context.packageManager)?.toString().orEmpty()
        } catch (e: Exception) {
            ""
        }
        prefs(context).edit().putStringSet(SEEN, old + "$packageName\t$label").apply()
    }

    /** المثبّت من القايمة دي: أندرويد بيرد بس على اللي متعلن في `<queries>`. */
    fun installed(context: Context, packages: List<String>): List<Map<String, String?>> {
        val manager = context.packageManager
        return packages.mapNotNull { name ->
            try {
                val info = manager.getApplicationInfo(name, 0)
                mapOf("package" to name, "label" to manager.getApplicationLabel(info).toString())
            } catch (e: Exception) {
                null
            }
        }
    }
}
