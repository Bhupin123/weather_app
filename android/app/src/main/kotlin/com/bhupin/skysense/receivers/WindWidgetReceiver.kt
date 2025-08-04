package com.bhupin.skysense.receivers

import HomeWidgetGlanceWidgetReceiver
import com.bhupin.skysense.widgets.WindWidget

class WindWidgetReceiver : HomeWidgetGlanceWidgetReceiver<WindWidget>() {
    override val glanceAppWidget = WindWidget()
}