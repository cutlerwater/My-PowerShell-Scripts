#Load Assemblies
 [System.Reflection.Assembly]::LoadWithPartialName("System.Windows.Forms") | Out-Null
 [System.Reflection.Assembly]::LoadWithPartialName("System.Drawing") | Out-Null
	
#  ---- Display Main Screen ----#

Function Display-MainScreen
{
	$Form.Controls.Add($Listbox1)
	$Form.Controls.Add($Button1)
	$Form.Controls.Add($Button2)
	$Form.Controls.Add($Label1)
}
	
#Return Button Click function
Function Return-MainScreen
{
	$Form.Controls.Remove($Outputbox)
	$Form.Controls.Remove($Label2)
	$Form.Controls.Remove($Button3)
	$Form.Refresh()
	Display-MainScreen
}
# Ok button click action

Function Display-VMInfo($ChosenItem)
{ 
#clear window
$Form.Controls.Remove($Listbox1)
$Form.Controls.Remove($Label1)
$Form.Controls.Remove($Button1)
$Form.Controls.Remove($Button2)
$Form.Refresh()

Add-Type -AssemblyName System.Windows.Forms

# Get VM info

$SelectedVM = Get-VM -ComputerName BadBoy $ChosenItem
$Name = $SelectedVM.VMName
$State = $SelectedVM.State
$RunTime = $SelectedVM.UpTime
$Memory = $SelectedVM.MemoryAssigned
$CPU = $SelectedVM.ProcessorCount

#Create Text

### Important: using apostraphes instead of quotation marks breaks the script

$Outputbox.text = "VM State: " + $State + "`r`nVM UpTime: " + $RunTime + "`r`n" + "Memory Assigned: " + $Memory + "`r`n" + "CPU Usage" + $CPU
$Label2.text = "Your selected virtual machine: " + $ChosenItem

# Display Text
$Form.Controls.Add($Label2)
$Form.Controls.Add($Outputbox)
$Form.Controls.Add($Button3)
}

# Display all GUI Objects

#Define Label1 - The please make a selection Text
	$Label1 = New-Object System.Windows.Forms.Label
	$Label1.AutoSize = $True
	$Label1.Location = new-object System.Drawing.Size(20,50)
	$Label1.ForeColor = "Black"
	$Label1.Text = "Please select a VM from the list."
	
#Define Label2 - This is the Selected VM Text
	$Label2 = New-Object System.Windows.Forms.Label
	$Label2.AutoSize = $True
	$Label2.Location = new-object System.Drawing.Size(10,10)
	$Label2.ForeColor = "Black"
	$Label2.Text = "Your selected virtual machine:"

#Define output Box
	$OutputBox = New-Object System.Windows.Forms.textbox
	$OutputBox.Location = new-object system.Drawing.Size(10,30)
	$OutputBox.Size = new-object system.drawing.size(200,100)
	$OutputBox.Multiline = $true
	$OutputBox.ScrollBars = "Vertical"

#Define List Box - This will display the vms that can be selected
	$Listbox1 = New-Object System.Windows.Forms.ListBox
	$Listbox1.Location = New-Object System.Drawing.Size(20,80)
	$Listbox1.size = New-Object System.Drawing.Size(260,20)
	$Listbox1.Height = 80
	
	#This code populates the list box with VM names
	$VirtualMachines = Get-VM -ComputerName BadBoy
	ForEach ($VM in $VirtualMachines)
		{
		[void] $ListBox1.Items.Add($VM.Name)
		}
#Define Button 1 - This is the selection screen's ok Button
	$Button1 = new-object System.Windows.Forms.Button
	$Button1.Location = new-object System.Drawing.Size(20,170)
	$Button1.Size = new-object System.Drawing.Size(70,30)
	$Button1.BackColor = "Red"
	$Button1.Text = "Ok"
	$Button1.Add_Click({$ChosenItem=$ListBox1.SelectedItem;Display-VMInfo $ChosenItem})
	
#Define Button 2 - This is the selection screen's cancel Button
	$Button2 = new-object System.Windows.Forms.Button
	$Button2.Location = new-object System.Drawing.Size(120,170)
	$Button2.Size = new-object System.Drawing.Size(70,30)
	$Button2.BackColor = "Red"
	$Button2.Text = "Cancel"
	$Button2.Add_Click({$Form.Close()})
	
#Define Button 3 - This is the VM Info screen's return Button
	$Button3 = new-object System.Windows.Forms.Button
	$Button3.Location = new-object System.Drawing.Size(50,150)
	$Button3.Size = new-object System.Drawing.Size(70,30)
	$Button3.BackColor = "Red"
	$Button3.Text = "Return"
	$Button3.Add_Click({Return-MainScreen})
	
# This is the end of the object definition section



#Create Form
$Form = New-Object System.Windows.Forms.Form
$Form.width = 400
$Form.height = 400
$Form.BackColor = "LightGreen"
$Form.FormBorderStyle = [System.Windows.Forms.FormBorderStyle]::Fixed3D
$Form.Text = "Bad Boy virtual machines"
$Form.maximumsize = new-object System.Drawing.Size(525,350)
$Form.startposition = "centerscreen"
	$Form.KeyPreview = $True
	$Form.Add_KeyDown({if($_.KeyCode -eq "Enter") {}})
	$Form.Add_KeyDown({if($_.KeyCode -eq "Escape")
	{$Form.Close()}})


Display-MainScreen
$Form.Add_Shown({$Form.Activate()})
$Form.ShowDialog()
	<# $Form = New-Object System.Windows.Forms.Form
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
	
 # Define Label
 
	$Label1 = New-Object System.Windows.Forms.Label
	$Label1.Text = "Hi there"
	$Label1.AutoSize = $True
	$Label1.Location = new-object System.Drawing.Size(100,50)
	
	$Label2 = New-Object System.Windows.Forms.Label
	$Label2.Text = "What are you doing Dave?"
	# $Label2.FontSize = 20
	# $Label2.Color = "Red"
	$Label2.AutoSize = $True
	$Label2.Location = new-object System.Drawing.Size(100,100)
	
# Define Text Box
	$Text1 = new-object System.Windows.Forms.textbox
	# $Text1.Text = "Text box"
	$Text1.AutoSize = $True
	$Text1.Location = new-object System.Drawing.Size(100,200)
	
# Define Button 1
	$Button1 = new-object System.Windows.Forms.Button
	$Button1.Location = new-object System.Drawing.Size(249,132)
	$Button1.Size = new-object System.Drawing.Size(80,20)
	$Button1.Text = "Press me"
	$Button1.Add_Click({DisplayHelloWorldText})
	
	
	

	
# Add the labels to the Form
 $Form.Controls.Add($Label1)
 $Form.Controls.Add($Button1)
 # $Form.Controls.Add($Label2)
 $Form.Controls.Add($Text1)
 
 
 # Display Form
  $Form.Add_Shown({$Form.Activate()})
  $Form.ShowDialog() #>
 