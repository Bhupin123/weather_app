package com.bhupin.skysense.receivers

import HomeWidgetGlanceWidgetReceiver
import com.bhupin.skysense.widgets.ForecastWidget

class ForecastWidgetReceiver : HomeWidgetGlanceWidgetReceiver<ForecastWidget>() {
    override val glanceAppWidget = ForecastWidget()
}