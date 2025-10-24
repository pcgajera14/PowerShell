<#
.VERSION
    1.1.0.1

.AUTHOR
    PARTH GAJERA

.SYNOPSIS
    This is a script that dose powershell hello world script.
    
.DESCRIPTION
    In this script, when you enter the file name
      
.NOTE
    In thispower shell script i do some extra operation like i use count method, switch case than if file is exist so after deleting file script will ask you to create file. 
    also, i take user input for adding words like how many time user wants to add words.
#>




#In below line I am asking for a name and creating a file.
$name = Read-Host " +  Please tell me your name"
$path = "D:\power shell\$name.txt"


#Below I am checking weather file is available or not so condition can act accordingly.
if(Test-Path $path) 
{
    Write-Host " +  File is exists" -BackgroundColor Red -ForegroundColor White
    $YN=Read-Host -Prompt "Do you want to delete file..?? Y/N"
    if($YN -eq "Y")
    {
    
    Remove-Item -Path $path -Force
    Write-Host " +  File is Deleted" -BackgroundColor Red -ForegroundColor White

    #After deleting file, now i am creating new file 
    $name = Read-Host " +  Please enter your new file name"
    $path = "D:\power shell\$name.txt"


    
    #Below code will create file and add file name inside the file
    Write-Host " +  File is not exists but just created!!" -BackgroundColor Red -ForegroundColor White
    New-Item $path -ItemType file
    Add-Content -Value $name -Path $path


        #Below I am fetching name from the file and printing welcome message.
        
        $text = Get-Content -Path $path
        Write-Host " +  Welcome $text !"

        #Below I am checking that file is already created or not and adding words to the file.
        $j=1
        $i=1
        $word = ""
        $wordFile = "D:\power shell\$name.txt"
             #Here i take user input like how many time user want to add worlds
             $count= read-host -Prompt "How many times do you want to enter words"

             for($i=1; $i -le $count; $i++)
             {
                $word = Read-Host "$j +  Enter a word"
                $j++
                if($word -eq "")
                {
                    Write-Host " +  You have entered empty number but it's ok!" -ForegroundColor Black
                }
                if(Test-Path $wordFile) 
                {
                   Add-Content -Path $wordFile -Value $word
                } 
                else 
                {
                    New-Item -Path $wordFile -ItemType File -Force
                    Add-Content -Path $wordFile -Value $word
                }
             }

        #Here i use switch case for addtion consept
        #A switch case available on page number 24 in ppt in week-5 - PPT name is Comparison_if_and_switch_101

        Write-Host "1- do you want to again add word one more time" -BackgroundColor Red -ForegroundColor green
        Write-Host "2- exit" -BackgroundColor Red -ForegroundColor White

                $switch = read-host -Prompt "Enter your Decision"
                switch($switch){

                    1{
                        $j=1
                        $i=1
                        $word = ""
                        $wordFile = "D:\power shell\$name.txt"

                        $count= read-host -Prompt "How many times do you want to enter words"

                        for($i=1; $i -le $count; $i++)
                        {
                        $word = Read-Host "$j +  Enter a word"
                        $j++
                         if($word -eq "")
                        {
                            Write-Host " +  You have entered empty number but it's ok!" -ForegroundColor Black
                        }
                        if(Test-Path $wordFile) 
                        {
                            Add-Content -Path $wordFile -Value $word
                        } 
                        else 
                        {
                            New-Item -Path $wordFile -ItemType File -Force
                            Add-Content -Path $wordFile -Value $word
                        }
                     }
                 }

        }   

#Below I am fetching words from the text file.
$wordText = Get-Content -Path $wordFile
Write-Host " +  FILE OUTPUT IS :" -ForegroundColor Green -BackgroundColor Black -NoNewline
Write-Host "$wordText" -ForegroundColor Yellow
#below i use count method for additional consept
Write-Host " +  Total words are :" -ForegroundColor green -BackgroundColor Black -NoNewline
Write-Host ""$wordText.Count"" -ForegroundColor Yellow



        #Below I am asking user's choicee that he/she want to delete the file or not.
        $wish = Read-Host " +  Do you wish to delete the list of words? (yes/no)"
            if($wish -eq "yes") 
            {
                Remove-Item -Path $wordFile -Force
                Write-Host " +  Your word list will be deleted!" -ForegroundColor Red
            } 
            elseif($wish -eq "no")
            {
                Write-Host " +  Your word list will be not deleted!" -ForegroundColor Green
            }
            else
            {
                Write-Host " +  Wrong choice Your word list will not delete!" -ForegroundColor Black
            }

#Below I am printing current timing(Second and MiliSeconds)
Write-Host " +  The Second is" $(get-date).Second -ForegroundColor Red  -NoNewline
Write-Host " +  The milisecond is" $(get-date).Millisecond -ForegroundColor Green
#I am printing current seconds and milisecond

    

    }elseif($YN -eq "N"){
    
    Write-Host " +  Script will halt" -BackgroundColor Red -ForegroundColor White
     
    }
     
   
}else 

{
    #Below code will create file and add file name inside the file
    Write-Host " +  File is not exists but just created!!" -BackgroundColor Red -ForegroundColor White
    New-Item $path -ItemType file
    Add-Content -Value $name -Path $path


        #Below I am fetching name from the file and printing welcome message.
        $text = Get-Content -Path $path
        Write-Host " +  Welcome $text !"

        #Below I am checking that file is already created or not and adding words to the file.
        $j=1
        $i=1
        $word = ""
        $wordFile = "D:\power shell\$name.txt"
        #Here i take user input like how many time user want to add worlds
        $count= read-host -Prompt "How many times do you want to enter words"

            for($i=1; $i -le $count; $i++)
            {
                $word = Read-Host "$j +  Enter a word"
                $j++
                if($word -eq "")
                {
                    Write-Host " +  You have entered empty number but it's ok!" -ForegroundColor Black
                }
                if(Test-Path $wordFile) 
                {
                  Add-Content -Path $wordFile -Value $word
                } 
                else 
                {
                    New-Item -Path $wordFile -ItemType File -Force
                    Add-Content -Path $wordFile -Value $word
                }
            }

#Here i use switch case for addtion consept 
#A switch case available on page number 24 in ppt in week-5 - PPT name is Comparison_if_and_switch_101
Write-Host "1- do you want to again add word one more time" -BackgroundColor Red -ForegroundColor green
Write-Host "2- exit" -BackgroundColor Red -ForegroundColor White

        $switch = read-host -Prompt "Enter your Decision"
        switch($switch){

                1{
                    $j=1
                    $i=1
                    $word = ""
                    $wordFile = "D:\power shell\$name.txt"

                    $count= read-host -Prompt "How many times do you want to enter words"

                    for($i=1; $i -le $count; $i++)
                    {
                    $word = Read-Host "$j +  Enter a word"
                    $j++
                     if($word -eq "")
                    {
                        Write-Host " +  You have entered empty number but it's ok!" -ForegroundColor Black
                    }
                    if(Test-Path $wordFile) 
                    {
                        Add-Content -Path $wordFile -Value $word
                    } 
                    else 
                    {
                        New-Item -Path $wordFile -ItemType File -Force
                        Add-Content -Path $wordFile -Value $word
                    }
                }
                     }

        }   

#Below I am fetching words from the text file.
$wordText = Get-Content -Path $wordFile
Write-Host " +  FILE OUTPUT IS :" -ForegroundColor Green -BackgroundColor Black -NoNewline
Write-Host "$wordText" -ForegroundColor Yellow
#below i use count method for additional consept
Write-Host " +  Total words are :" -ForegroundColor green -BackgroundColor Black -NoNewline
Write-Host ""$wordText.Count"" -ForegroundColor Yellow




        #Below I am asking user's choicee that he/she want to delete the file or not.
        $wish = Read-Host " +  Do you wish to delete the list of words? (yes/no)"
            if($wish -eq "yes") 
            {
                Remove-Item -Path $wordFile -Force
                Write-Host " +  Your word list will be deleted!" -ForegroundColor Red
            } 
            elseif($wish -eq "no")
            {
                Write-Host " +  Your word list will be not deleted!" -ForegroundColor Green
            }
            else
            {
                Write-Host " +  Wrong choice Your word list will not delete!" -ForegroundColor Black
            }

#Below I am printing current timing(Second and MiliSeconds)
Write-Host " +  The Second is" $(get-date).Second -ForegroundColor Red  -NoNewline
Write-Host " +  The milisecond is" $(get-date).Millisecond -ForegroundColor Green
# I am printing current seconds and miliseconds
 

}