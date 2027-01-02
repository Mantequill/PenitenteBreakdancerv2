class_name ChartData

enum Chart {
	LVL1 = 0
}

#CÓMO COÑO REFERENCIO ESTO
const FIRSTLVL_DATA: Array[Array] = [
	[1,0,0,0, 1,0,0,0, 0,0,0,0, 1,0,0,0]
]

static func get_chart_data(chart: Chart):
	match chart:
		ChartData.Chart.LVL1:
			return ChartData.FIRSTLVL_DATA
