#Load Assemblies
 [System.Reflection.Assembly]::LoadWithPartialName("System.Windows.Forms") | Out-Null
 [System.Reflection.Assembly]::LoadWithPartialName("System.Drawing") | Out-Null
 
 #Define Label
 
	$Label1 = New-Object System.Windows.Forms.Label
	$Label2 = New-Object System.Windows.Forms.Label
	$Label1.Text = "Hi there"
	$Label2.Text = "What are you doing Dave?"
	$Label1.AutoSize = $True
	$Label1.Location = new-object System.Drawing.Size(100,100)
	$Label2.AutoSize = $True
	$Label2.Location = new-object System.Drawing.Size(100,120)
	
#Create Form
	$Form = New-Object System.Windows.Forms.Form
	$Form.Width = 525
	$Form.Height = 350
	$Form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::Fixed3D
	$Form.Text = "Cutlerwater PowerShell GUI Application"
	$Form.maximumsize = new-object System.Drawing.Size(525,350)
	$Form.startposition = "centerscreen"
	$Form.KeyPreview = $True
	$Form.Add_KeyDown({if($_.KeyCode -eq "Enter") {}})
	$Form.Add_KeyDown({if($_.KeyCode -eq "Escape")
	{$Form.Close()}}) 
	
#Add the labels to the Form
 $Form.Controls.Add($Label1)
 $Form.Controls.Add($Label2)
 
 #Display Form
  $Form.Add_Shown({$Form.Activate()})
  $Form.ShowDialog()
 