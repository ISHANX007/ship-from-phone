package dev.ishanx.shipfromphone

import android.app.Activity
import android.os.Bundle
import android.view.Gravity
import android.widget.TextView

/** Sample screen. Replace this app with your own; the workflow stays the same. */
class MainActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val version = packageManager.getPackageInfo(packageName, 0).versionName
        setContentView(TextView(this).apply {
            text = "Built on GitHub Actions from a phone.\nVersion $version"
            textSize = 20f
            gravity = Gravity.CENTER
        })
    }
}
