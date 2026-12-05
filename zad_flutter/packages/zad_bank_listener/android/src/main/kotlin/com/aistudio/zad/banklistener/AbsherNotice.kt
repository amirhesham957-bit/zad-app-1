package com.aistudio.zad.banklistener

/**
 * إشعار تطبيق أبشر: النوع والتاريخ بس (بند ٦٠). النص الأصلي مابيتحفظش خالص، فمفيش
 * رقم هوية ولا لوحة ولا كود يتخزن لا على الموبايل ولا على السيرفر.
 *
 * الناتج جملة من عندنا؛ ومن غير نوع معروف **و**تاريخ مابيتحفظش حاجة.
 */
internal object AbsherNotice {

    const val TITLE = "أبشر"

    fun isAbsher(packageName: String): Boolean =
        packageName == "sa.gov.moi" || packageName.startsWith("sa.gov.moi.") ||
            packageName.contains("absher", ignoreCase = true)

    // أول تطابق بيكسب: المخالفة قبل الرخصة (نص المخالفة ممكن يذكر الرخصة).
    private val KINDS: List<Pair<Regex, String>> = listOf(
        Regex("مخالف|violation", RegexOption.IGNORE_CASE) to "سداد مخالفة مرورية",
        Regex("إقامة|اقامة|الإقامة|iqama", RegexOption.IGNORE_CASE) to "انتهاء الإقامة",
        Regex("رخص|licen[cs]e", RegexOption.IGNORE_CASE) to "انتهاء الرخصة",
        Regex("استمارة|registration", RegexOption.IGNORE_CASE) to "انتهاء الاستمارة",
        Regex("جواز|passport", RegexOption.IGNORE_CASE) to "انتهاء الجواز",
        Regex("هوية|national id", RegexOption.IGNORE_CASE) to "انتهاء الهوية",
        Regex("موعد|appointment", RegexOption.IGNORE_CASE) to "موعد",
    )

    // سنة من أربع أرقام ميلادي (20xx) أو هجري (14xx) عشان أرقام الهوية واللوحات ماتتحسبش.
    private val YEAR_FIRST = Regex("(?<!\\d)(20\\d\\d|14\\d\\d)[-/.](\\d{1,2})[-/.](\\d{1,2})(?!\\d)")
    private val DAY_FIRST = Regex("(?<!\\d)(\\d{1,2})[-/.](\\d{1,2})[-/.](20\\d\\d|14\\d\\d)(?!\\d)")

    private fun latinDigits(text: String): String = buildString {
        for (c in text) {
            append(
                when (c) {
                    in '٠'..'٩' -> '0' + (c - '٠')
                    in '۰'..'۹' -> '0' + (c - '۰')
                    else -> c
                },
            )
        }
    }

    private fun date(year: String, month: String, day: String): String? {
        val m = month.toInt()
        val d = day.toInt()
        if (m !in 1..12 || d !in 1..31) return null
        return "$year-${month.padStart(2, '0')}-${day.padStart(2, '0')}"
    }

    private fun firstDate(text: String): String? {
        YEAR_FIRST.find(text)?.let { m ->
            val (y, mo, d) = m.destructured
            return date(y, mo, d)
        }
        DAY_FIRST.find(text)?.let { m ->
            val (d, mo, y) = m.destructured
            return date(y, mo, d)
        }
        return null
    }

    /** «النوع التاريخ»، أو null لو واحد منهم مش موجود. */
    fun reduce(title: String, text: String): String? {
        val all = latinDigits("$title\n$text")
        val kind = KINDS.firstOrNull { it.first.containsMatchIn(all) }?.second ?: return null
        val on = firstDate(all) ?: return null
        return "$kind $on"
    }
}
