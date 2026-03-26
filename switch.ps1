# Echo press key without a switch

#$A = Read-Host "Enter a letter from A to D"

#Write-Host 'You Typed'$A

# A simple switch example
 $L = Read-Host "Enter a choice from either Python, Java, R, C++ or Neither"
 Switch($L)
 {
	Python{Write-Host 'You picked Python, good choice!  It probably is the most popular right now and very useful'}
	Java{Write-Host 'You picked Java, also a good choice!  It seems like a harder language to learn but has a lot of capabilities.'}
	R{Write-Host 'I do not know much about R, other than it is good for data science and it looks good on a resume'}
	C++{Write-Host 'Old school huh?  C++ is still useful but I just do not know enough to comment.'}
	Neither{Write-Host 'Bad choice'}
	Default{Write-Host 'You did not choose one of the options correctly.'}
	}
	