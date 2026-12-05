package com.aistudio.zad.banklistener

import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

/** بند ٦٠: البنك والـSMS زي ما هم، والباقي باختيار العميل، والطفل ولا حاجة. */
class ReadingChoiceTest {

    private fun allowed(
        pkg: String,
        sms: String? = null,
        chosen: Set<String> = emptySet(),
        child: Boolean = false,
    ) = ReadingChoice.allowed(pkg, sms, chosen, child)

    @Test
    fun `banks and sms apps are read with nothing chosen`() {
        assertTrue(allowed("com.google.android.apps.messaging"))
        assertTrue(allowed("com.samsung.android.messaging"))
        assertTrue(allowed("com.alrajhibank.activity"))
        assertTrue(allowed("com.example.sms", sms = "com.example.sms"))
    }

    @Test
    fun `another app is read only once chosen`() {
        assertFalse(allowed("com.talabat"))
        assertTrue(allowed("com.talabat", chosen = setOf("com.talabat")))
    }

    @Test
    fun `a child account reads nothing`() {
        assertFalse(allowed("com.google.android.apps.messaging", child = true))
        assertFalse(allowed("com.talabat", chosen = setOf("com.talabat"), child = true))
    }

    @Test
    fun `chat apps stay ignored before any choice is looked at`() {
        listOf("com.whatsapp", "org.telegram.messenger", "com.facebook.orca", "com.imo.android.imoim")
            .forEach { assertTrue(it, NotificationContent.isIgnored(it, "com.aistudio.zad")) }
    }
}
