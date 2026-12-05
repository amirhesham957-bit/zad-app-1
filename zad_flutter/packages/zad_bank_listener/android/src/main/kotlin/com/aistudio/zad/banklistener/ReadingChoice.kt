package com.aistudio.zad.banklistener

/**
 * أنهي تطبيق نص إشعاره بيتاخد (بند ٦٠).
 *
 * البنوك المعروفة وتطبيقات الـSMS بتتقري زي ما كانت (قناة البنك)، وأي تطبيق تاني
 * لأ غير لو العميل اختاره. حساب الطفل مابيتقريلوش حاجة. تطبيقات الشات مستبعدة قبل
 * ما نوصل هنا ([NotificationContent.isIgnored]) فاختيارها مابيعملش حاجة.
 */
internal object ReadingChoice {

    /** نسخة `kTrackedFinancialApps` في Dart (تست التطابق بيقارنهم). */
    val FINANCIAL_APPS: Set<String> = setOf(
        "com.alrajhibank.activity",
        "sa.alinma.mobile",
        "com.ncb.alahlimobile",
        "sa.com.riyadbank.mobile",
        "com.bankalbilad.mobile",
        "sa.com.sabb.sabbmobile",
        "com.stcpay.stcpay",
        "com.cib.egypt",
        "com.nbe.mobilebanking",
        "com.banquemisr.mobile",
        "com.vodafone.vodafonecash",
        "com.fawry.myfawry",
        "com.instapay.ipn",
        "com.emiratesnbd.mobilebanking",
        "ae.mashreq.mashreqmobile",
        "com.nbk.mobile",
        "qa.qnb.mobile",
        "com.garanti.cepsubesi",
        "com.ziraat.ziraatmobil",
        "com.pozitron.iscep",
        "com.paypal.android.p2pmobile",
        "com.wise.android",
    )

    /**
     * تطبيقات الرسايل النصية المعروفة، غير الافتراضي اللي أندرويد بيقول عليه: رسالة
     * البنك بتوصل كإشعار من واحد منهم.
     */
    val SMS_APPS: Set<String> = setOf(
        "com.google.android.apps.messaging",
        "com.samsung.android.messaging",
        "com.android.mms",
        "com.android.messaging",
        "com.huawei.message",
        "com.hihonor.mms",
        "com.coloros.mms",
        "com.oneplus.mms",
        "com.sonyericsson.conversations",
        "com.motorola.messaging",
        "com.lge.message",
    )

    /** بيتقري من غير اختيار. */
    fun isAlwaysRead(packageName: String, defaultSmsApp: String?): Boolean =
        packageName in FINANCIAL_APPS || packageName in SMS_APPS || packageName == defaultSmsApp

    fun allowed(
        packageName: String,
        defaultSmsApp: String?,
        chosen: Set<String>,
        childAccount: Boolean,
    ): Boolean = !childAccount && (isAlwaysRead(packageName, defaultSmsApp) || packageName in chosen)
}
