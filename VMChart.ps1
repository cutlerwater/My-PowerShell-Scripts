#Load Assembly
Add-Type -AssemblyName System.Windows.Forms.DataVisualization

#chart object

$chart1 = New-Object System.Windows.Forms.DataVisualization.Charting.chart
$chart1.Width = 800
$chart1.Height = 700
$chart1.BackColor = [System.Drawing.Color]::yellow

#title 

[void]$chart1.Titles.Add("Cutlerwater Sales")
$chart1.Titles[0].Font="Verdana, 20pt"
$chart1.Titles[0].Alignment = "topCenter"

#chart area

$chartarea = New-Object System.Windows.Forms.DataVisualization.Charting.chartarea
$chartarea.Name = "Chart Area"
$chartarea.AxisY.Title = "Users"
$chartarea.AxisX.Title = "MS Product"
$chartarea.AxisY.Interval = 1
$chartarea.AxisX.Interval = 1
$chart1.ChartAreas.Add($chartarea)
#$ChartArea.Area3DStyle.Enable3D=$True
#$ChartArea.Area3DStyle.Inclination = 80

# legend
$legend = New-Object System.Windows.Forms.DataVisualization.Charting.legend
$legend.name = "Legend"
$chart1.Legends.Add($legend)

#data source
#$DataSource1 = @{PowerApps=15; PowerAutomate=10; PowerBI=7; Forms=2; Delve=1}
$VMs = Get-VM -ComputerName BadBoy
ForEach ($VM in $VMs){
	$CPU = Get-VMProcessor -ComputerName BadBoy $VM.Name 
	$DataSource1 = $DataSource1 + @{$VM.Name = $CPU.Count}
}

#Sample Data series
[void]$chart1.Series.Add("Virtual CPU")
#$chart1.Series["Virtual CPU"].ChartType = "Column"
#$chart1.Series["Virtual CPU"].ChartType = "Bar"
#$chart1.Series["Virtual CPU"].ChartType = "line"
$chart1.Series["Virtual CPU"]["DrawingStyle"] = "Cylinder"

#Pie chart
#$chart1.Series["Cutlerwater Users"].ChartType = "Pie"
#$chart1.Series["Cutlerwater Users"]["PieLabelStyle"]= "Outside"
#$chart1.Series["Cutlerwater Users"]["PieLineColor"]= "Red"
#$chart1.Series["Cutlerwater Users"]["PieDrawingStyle"]= "Concave"

$chart1.Series["Virtual CPU"].BorderWidth = 3
$chart1.Series["Virtual CPU"].IsVisibleInLegend = $true
$chart1.Series["Virtual CPU"].chartarea = "Chart Area"
$chart1.Series["Virtual CPU"].legend = "Legend"
$chart1.Series["Virtual CPU"].color = "Red"
$chart1.Series["Virtual CPU"].Points.DataBindXY($DataSource1.keys, $DataSource1.Values)

#display the chart on a Form

$Form = New-Object Windows.Forms.Form
$Form.Text = "PowerShell Chart"
$Form.Width = 800
$Form.Height = 800
$Form.controls.add($Chart1)
$Form.Add_Shown({$Form.Activate()})
$Form.ShowDialog()

$Chart1.SaveImage('C:\Users\cutle\OneDrive\All Development\PowerShell\chart.jpeg', 'jpeg')