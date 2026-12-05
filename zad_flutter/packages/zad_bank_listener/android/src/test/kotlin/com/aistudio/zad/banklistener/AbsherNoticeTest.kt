package com.aistudio.zad.banklistener

import org.junit.Assert.assertEquals
import org.junit.Assert.assertNull
import org.junit.Assert.assertTrue
import org.junit.Test

/** بند ٦٠: من أبشر النوع والتاريخ بس. */
class AbsherNoticeTest {

    @Test
    fun `keeps the kind and the date, drops ids, plates and codes`() {
        assertEquals(
            "انتهاء الإقامة 2027-01-05",
            AbsherNotice.reduce("أبشر", "إقامة رقم 2456789012 تنتهي في 05/01/2027 رمز 991234"),
        )
        assertEquals(
            "سداد مخالفة مرورية 1448-05-12",
            AbsherNotice.reduce("Absher", "مخالفة على اللوحة أ ب ج 1234 بتاريخ ١٤٤٨/٠٥/١٢ بمبلغ 300"),
        )
    }

    @Test
    fun `without a known kind or a date nothing is kept`() {
        assertNull(AbsherNotice.reduce("أبشر", "رمز التحقق 445566"))
        assertNull(AbsherNotice.reduce("أبشر", "رخصتك رقم 1234567890"))
        assertNull(AbsherNotice.reduce("أبشر", "رسالة عامة 01/01/2027"))
    }

    @Test
    fun `only the absher packages`() {
        assertTrue(AbsherNotice.isAbsher("sa.gov.moi"))
        assertTrue(AbsherNotice.isAbsher("sa.gov.moi.business"))
        assertTrue(!AbsherNotice.isAbsher("sa.gov.moia"))
    }
}
