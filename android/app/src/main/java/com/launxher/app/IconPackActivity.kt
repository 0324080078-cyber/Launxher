package com.launxher.app

import android.app.Activity
import android.os.Bundle

/**
 * IconPackActivity exposes the Launxher icon pack to compatible launchers
 * (Nova, ADW, Smart Launcher, etc.) via standard intent filters defined in
 * AndroidManifest.xml.
 *
 * For a full icon pack integration, the activity would parse AppFilter.xml
 * and present a drawable picker. This stub satisfies the intent filter
 * requirements so launchers detect the pack.
 */
class IconPackActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Return to caller – the actual icon selection UI is handled through
        // the launcher's own icon picker which reads AppFilter.xml.
        finish()
    }
}
