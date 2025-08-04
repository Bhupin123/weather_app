package com.bhupin.skysense.receivers

import HomeWidgetGlanceWidgetReceiver
import com.bhupin.skysense.widgets.DateCurrentWidget

class DateCurrentWidgetReceiver : HomeWidgetGlanceWidgetReceiver<DateCurrentWidget>() {
    override val glanceAppWidget = DateCurrentWidget()
}