#Load Assemblies
 [System.Reflection.Assembly]::LoadWithPartialName("System.Windows.Forms") | Out-Null
 [System.Reflection.Assembly]::LoadWithPartialName("System.Drawing") | Out-Null
	
#Define Button Click function

Function DisplayHelloWorldText
{ 
$Form.Controls.Add($Label2) }

#Create Form
	$Form = New-Object System.Windows.Forms.Form
	$Form.Width = 525
	$Form.Height = 350
	$Form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::Fixed3D
	$Form.Text = "Cutlerwater PowerShell GUI Application"
	$Form.maximumsize = new-object System.Drawing.Size(500,500)
	$Form.startposition = "Centerscreen"
	$Form.KeyPreview = $True
	$Form.Add_KeyDown({if($_.KeyCode -eq "Enter") {}})
	$Form.Add_KeyDown({if($_.KeyCode -eq "Escape")
	{$Form.Close()}}) 
	
 #Define Label
 
	$Label1 = New-Object System.Windows.Forms.Label
	$Label1.Text = "Hi there"
	$Label1.AutoSize = $True
	$Label1.Location = new-object System.Drawing.Size(100,50)
	
	$Label2 = New-Object System.Windows.Forms.Label
	$Label2.Text = "What are you doing Dave?"
	#$Label2.FontSize = 20
	#$Label2.Color = "Red"
	$Label2.AutoSize = $True
	$Label2.Location = new-object System.Drawing.Size(100,100)
	
# Define Text Box
	$Text1 = new-object System.Windows.Forms.textbox
	#$Text1.Text = "Text box"
	$Text1.AutoSize = $True
	$Text1.Location = new-object System.Drawing.Size(100,200)
	
# Define Button 1
	$Button1 = new-object System.Windows.Forms.Button
	$Button1.Location = new-object System.Drawing.Size(249,132)
	$Button1.Size = new-object System.Drawing.Size(80,20)
	$Button1.Text = "Press me"
	$Button1.Add_Click({DisplayHelloWorldText})
	
	
	

	
#Add the labels to the Form
 $Form.Controls.Add($Label1)
 $Form.Controls.Add($Button1)
 #$Form.Controls.Add($Label2)
 $Form.Controls.Add($Text1)
 
 
 #Display Form
  $Form.Add_Shown({$Form.Activate()})
  $Form.ShowDialog()
 