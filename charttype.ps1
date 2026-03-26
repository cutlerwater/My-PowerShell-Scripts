#Load Assembly
Add-Type -AssemblyName System.Windows.Forms.DataVisualization

#chart object

$chart1 = New-Object System.Windows.Forms.DataVisualization.Charting.chart
$chart1.Width = 600
$chart1.Height = 650
$chart1.BackColor = [System.Drawing.Color]::white

#title 

[void]$chart1.Titles.Add("Cutlerwater Sales")
$chart1.Titles[0].Font="Arial, 14pt"
$chart1.Titles[0].Alignment = "topLeft"

#chart area

$chartarea = New-Object System.Windows.Forms.DataVisualization.Charting.chartarea
$chartarea.Name = "ChartArea1"
$chartarea.AxisY.Title = "Price"
$chartarea.AxisX.Title = "Number Sold"
$chartarea.AxisY.Interval = 1
$chartarea.AxisX.Interval = 1
$chart1.ChartAreas.Add($chartarea)

# legend
$legend = New-Object System.Windows.Forms.DataVisualization.Charting.legend
$legend.name = "Legend"
$chart1.Legends.Add($legend)

#data source
$DataSource1 = @{PowerApps=-5; Blue=19; Green=7; Yellow=2; Purple=6}

#Sample Data series
[void]$chart1.Series.Add("Cutlerwater Sales")
$chart1.Series["Cutlerwater Sales"].ChartType = "Column"
$chart1.Series["Cutlerwater Sales"].BorderWidth = 3
$chart1.Series["Cutlerwater Sales"].IsVisibleInLegend = $true
$chart1.Series["Cutlerwater Sales"].chartarea = "ChartArea1"
$chart1.Series["Cutlerwater Sales"].legend = "Legend"
$chart1.Series["Cutlerwater Sales"].color = "Green"
$chart1.Series["Cutlerwater Sales"].Points.DataBindXY($DataSource1.keys, $DataSource1.Values)

#display the chart on a Form

$Form = New-Object Windows.Forms.Form
$Form.Text = "PowerShell Chart"
$Form.Width = 700
$Form.Height = 700
$Form.controls.add($Chart1)
$Form.Add_Shown({$Form.Activate()})
$Form.ShowDialog()

#Save the chart
$Chart.SaveImage(C:\Users\cutle\OneDrive\All Development\PowerShell\chart.jpeg', 'jpeg')