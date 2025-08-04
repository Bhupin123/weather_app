package com.bhupin.skysense.receivers

import HomeWidgetGlanceWidgetReceiver
import com.bhupin.skysense.widgets.CurrentWidget

class CurrentWidgetReceiver : HomeWidgetGlanceWidgetReceiver<CurrentWidget>() {
    override val glanceAppWidget = CurrentWidget()
}