$Host.UI.RawUI.WindowTitle = 'Delete-Temporary-Files 6.0'
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8
[Console]::InputEncoding  = [System.Text.Encoding]::UTF8
$OutputEncoding = [System.Text.Encoding]::UTF8

function Restart-AsAdmin {
    $pwsh = (Get-Process -Id $PID).Path
    Start-Process $pwsh -Verb RunAs -ArgumentList "-ExecutionPolicy Bypass -File `"$PSCommandPath`""
    clear
    exit
}

if ($IsMacOS) {
    Write-Host "Sorry, you are using MacOS, that isn't supported by Delete-Temporary-Files." -ForegroundColor Red
    Write-Host "The script will automatically close itself after 20 seconds, or press Ctrl+C (^C) to close this window."
    Start-Sleep -Seconds 20
    clear
    exit
}
if ($IsLinux) {
    Write-Host "Sorry, you are using Linux, that isn't supported by Delete-Temporary-Files." -ForegroundColor Red
    Write-Host "The script will automatically close itself after 20 seconds, or press Ctrl+C (^C) to close this window."
    Start-Sleep -Seconds 20
    clear
    exit
}

if ($PSVersionTable.PSEdition -eq 'Desktop' -or $IsWindows) {

Write-Host "Welcome to Delete-Temporary-Files!" -ForegroundColor Blue
Write-Host ""

$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "[WARNING]: You ran this script, without elevated priviliges. Some features may not work." -ForegroundColor Red
    Write-Host "Would you like to restart the script as administrator? [Y/n]" -ForegroundColor White
    $continueAnyway = Read-Host ":"
    if ($continueAnyway -match "n") {
        Write-Host "Removing the user's temporary files..." -ForegroundColor Cyan
        try {
            rm "C:\Users\Default\AppData\Local\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
            rm "$env:USERPROFILE\AppData\Local\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully removed the user's temporary files." -ForegroundColor Green
      }
      catch {
          Write-Error "Failed to remove the user's temporary files: $($_.Exception.Message)"
        }

      
        Write-Host "Clearing Recycle bin..." -ForegroundColor Cyan
        try {
            Clear-RecycleBin -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully cleared Recycle bin." -ForegroundColor Green
      }
      catch {
          Write-Error "Failed to clear the Recycle bin: $($_.Exception.Message)"
        }

        Write-Host "Removing the current user's Windows Error Reporting files..." -ForegroundColor Cyan
        try {
            rm "$env:USERPROFILE\AppData\Local\CrashDumps\*" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully removed Windows Error Reporting files." -ForegroundColor Green
      }
      catch {
          Write-Error "Failed to remove the current user's Windows Error Reporting files: $($_.Exception.Message)"
        }

        Write-Host "Would you like to remove your user's LOG files? [y/N]" -ForegroundColor White
        $userquestion1 = Read-Host ":"
        if ($userquestion1 -match "y") {
          Write-Host "Removing all log files of the current user..." -ForegroundColor Cyan
          try {
			      Get-ChildItem "$env:USERPROFILE\AppData" -Filter *.log -Recurse -File -Force -ErrorAction SilentlyContinue |
                    Where-Object DirectoryName -match '\\[^\\]*(logs?|temp|diagnostics)(\\|$)' |
                    Remove-Item -Force -ErrorAction SilentlyContinue
            Write-Host "Successfully removed all log files of the current user." -ForegroundColor Green
          }
          catch {
              Write-Error "Failed to remove the current user's log files: $($_.Exception.Message)"
            }
        }
        pause

    }
    else {
        Restart-AsAdmin
    }
}



$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
    if ($isAdmin) {

        Write-Host "Removing the user's temporary files..." -ForegroundColor Cyan
        try {
        	# rm "C:\Users\Default\AppData\Local\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue # Uncomment this line, to remove all files in C:\Temp. #
        	rm "$env:USERPROFILE\AppData\Local\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
      		rm "C:\Users\DefaultAppPool\AppData\Local\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully removed the user's temporary files." -ForegroundColor Green
      }
      catch {
          Write-Error "Failed to remove the current user's temporary files: $($_.Exception.Message)"
        }

        Write-Host "Removing the operating system's temporary files..." -ForegroundColor Cyan
        try {
        	rm "C:\Windows\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
        	rm "C:\Windows\SystemTemp\*" -Recurse -Force -ErrorAction SilentlyContinue
		      rm "C:\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully removed the operating system's temporary files." -ForegroundColor Green
      }
      catch {
          Write-Error "Failed to remove the operating system's temporary files: $($_.Exception.Message)"
        }

        Write-Host "Removing Prefetch files..." -ForegroundColor Cyan
        try {
        	rm "$env:SystemRoot\Prefetch\*" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully removed Prefetch files." -ForegroundColor Green
        }
        catch {
            Write-Error "Failed to remove Prefetch files: $($_.Exception.Message)"
          }

        Write-Host "Clearing Recycle bin..." -ForegroundColor Cyan
        try {
        	Clear-RecycleBin -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully cleared Recycle bin." -ForegroundColor Green
        }
        catch {
            Write-Error "Failed to clear the Recycle bin: $($_.Exception.Message)"
          }

        Write-Host "Clearing DNS Cache..." -ForegroundColor Cyan
        try {
        	ipconfig /flushdns
        Write-Host "Successfully cleared DNS Cache." -ForegroundColor Green
        }
        catch {
            Write-Error "Failed to clear the DNS Cache: $($_.Exception.Message)"
          }
	
	      Write-Host "Removing IIS temporary files..." -ForegroundColor Cyan
        try {
		      rm "C:\inetpub\temp\appPools\*" -Recurse -Force -ErrorAction SilentlyContinue
      	Write-Host "Successfully removed IIS temporary files." -ForegroundColor Green
        } catch {
            Write-Error "Failed to remove IIS temporary files: $($_.Exception.Message)"
          }

        Write-Host "Removing Delivery Optimization files..." -ForegroundColor Cyan
        try {
        	rm "C:\Windows\DeliveryOptimization\Cache\*" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully removed Delivery Optimization files." -ForegroundColor Green }
        catch {
            Write-Error "Failed to remove Delivery Optimization files: $($_.Exception.Message)"
          }

        Write-Host "Removing Windows Error Reporting files..." -ForegroundColor Cyan
        try {
        	rm "C:\Windows\Minidump\*" -Recurse -Force -ErrorAction SilentlyContinue
        	rm "$env:USERPROFILE\AppData\Local\CrashDumps\*" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully removed Windows Error Reporting files." -ForegroundColor Green
        }
        catch {
            Write-Error "Failed to remove Windows Error Reporting files: $($_.Exception.Message)"
          }

        Write-Host "Removing ActiveX temporary files, and Java Applet temporary files..." -ForegroundColor Cyan
        try {
        	rm "C:\Windows\Downloaded Program Files\*" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully removed ActiveX temporary files, and Java Applet temporary files." -ForegroundColor Green 
        }
        catch {
            Write-Error "Failed to remove the Java Applet temporary files, or/and the ActiveX temporary files: $($_.Exception.Message)"
          }*.log + -Recurse (pl. 325. és 388. sor):

        Write-Host "Would you like to delete Windows Update temporary files (Not recommended if an update is downloading or installing.) [y/N]" -ForegroundColor White
        $question1 = Read-Host ":"
            if ($question1 -match "y") {
                Write-Host "Removing Windows Update temporary files..." -ForegroundColor Cyan
                try {
                    $downloading = (Get-DeliveryOptimizationStatus -ErrorAction Stop | Where-Object Status -eq 'Downloading') -or (Get-BitsTransfer -AllUsers -ErrorAction Stop | Where-Object JobState -in 'Connecting', 'Transferring')

                    $installing = (New-Object -ComObject Microsoft.Update.Installer).IsBusy

                    $rebootPending = (New-Object -ComObject Microsoft.Update.SystemInfo).RebootRequired -or (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired') -or (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending')

                    if ($downloading -or $installing -or $rebootPending) {
                      Write-Host "[WARNING]: A download or update installation is in progress, or a restart is pending." -ForegroundColor Yellow
                      Write-Host ""
                      Write-Host "For security reasons, Windows Update temporary files can't be removed with this script." -ForegroundColor Yellow
                      Write-Host "After the Update is downloaded, and installed, and you rebooted, try again!" -ForegroundColor Yellow
                    }
                    else {
                      rm "C:\Windows\SoftwareDistribution\Download\*" -Recurse -Force -ErrorAction SilentlyContinue
                      Write-Host "Successfully removed Windows Update temporary files." -ForegroundColor Green
                    }
                }
                catch {
                  Write-Error "Failed to remove Windows Update temporary files: $($_.Exception.Message)"
                }
            }
            else {
                Write-Host "You cancelled removing the Windows Update Temporary Files." -ForegroundColor Yellow
            }

        Write-Host "Would you like to delete the files in Offline Web Pages Folder? [y/N]" -ForegroundColor White
        $question2 = Read-Host ":"
            if ($question2 -match "y") {
                Write-Host "Removing all files from the Offline Web Pages folder..." -ForegroundColor Cyan
                try {
                	rm "C:\Windows\Offline Web Pages\*" -Recurse -Force -ErrorAction SilentlyContinue
                Write-Host "Successfully removed the files from the Offline Web Pages folder." -ForegroundColor Green
                }
                catch {
                    Write-Error "Failed to remove the files in the Offline Web Pages folder: $($_.Exception.Message)"
                  }
            }
            else {
                Write-Host "You cancelled removing the files in the Offline Web Pages folder." -ForegroundColor Yellow
            }

        Write-Host "Would you like to delete the Windows LOG files? [y/N]" -ForegroundColor White
        $question3 = Read-Host ":"
            if ($question3 -match "y") {
                try {
		Write-Host "Removing Performance Logs..." -ForegroundColor Cyan
                	rm "C:\PerfLogs\*" -Recurse -Force -ErrorAction SilentlyContinue
		Write-Host "Successfully removed Performance Logs" -ForegroundColor Green
		
		Write-Host "Removing IIS logs..." -ForegroundColor Cyan
			rm C:\inetpub\logs\* -Recurse -Force -ErrorAction SilentlyContinue
		Write-Host "Successfully removed IIS logs." -ForegroundColor Green

		Write-Host "Removing Windows System LOGs..." -ForegroundColor Cyan
                	$pathWinLog = "C:\Windows\Logs"
                	Get-ChildItem -Path $pathWinLog -Recurse -File | ForEach-Object {
                		Remove-Item $_.FullName -Force -ErrorAction SilentlyContinue
                	}
                	rm "C:\Windows\comsetup.log" -Force -ErrorAction SilentlyContinue
                	rm "C:\Windows\DirectX.log" -Force -ErrorAction SilentlyContinue
                	rm "C:\Windows\DPINST.LOG" -Force -ErrorAction SilentlyContinue
                	rm "C:\Windows\DtcInstall.log" -Force -ErrorAction SilentlyContinue
                	rm "C:\Windows\iis.log" -Force -ErrorAction SilentlyContinue
                	rm "C:\Windows\PFRO.log" -Force -ErrorAction SilentlyContinue
                	rm "C:\Windows\setupact.log" -Force -ErrorAction SilentlyContinue
                	rm "C:\Windows\setuperr.log" -Force -ErrorAction SilentlyContinue
                	rm "C:\Windows\WindowsUpdate.log" -Force -ErrorAction SilentlyContinue
                	rm "C:\Windows\Panther\*" -Recurse -Force -ErrorAction SilentlyContinue
                	rm "C:\Windows\System32\LogFiles\*" -Recurse -Force -ErrorAction SilentlyContinue
			rm "C:\DumpStack.log" -Force -ErrorAction SilentlyContinue
			rm "C:\wacom\*.log" -Recurse -Force -ErrorAction SilentlyContinue
      rm "C:\wacom\*.tmp" -Recurse -Force -ErrorAction SilentlyContinue
			rm "C:\Windows\System32\Sysprep\Panther\*.log" -Recurse -Force -ErrorAction SilentlyContinue
			rm "C:\Windows\System32\HPCDLOG.LOG" -Force -ErrorAction SilentlyContinue
			rm "C:\Windows\System32\NetSetupMig.log" -Force -ErrorAction SilentlyContinue
			rm "C:\Windows\Panther\UnattendGC\*.log" -Recurse -Force -ErrorAction SilentlyContinue
		Write-Host "Successfully removed Windows LOG files." -ForegroundColor Green
                } catch {
                    Write-Error "Failed to remove the Windows System LOG files: $($_.Exception.Message)"
                  }

        Write-Host "Removing all log files of the current user..." -ForegroundColor Cyan
        try {
			Get-ChildItem "$env:USERPROFILE\AppData" -Filter *.log -Recurse -File -Force -ErrorAction SilentlyContinue | Where-Object DirectoryName -match '\\[^\\]*(logs?|temp|diagnostics)(\\|$)' | Remove-Item -Force -ErrorAction SilentlyContinue
      Write-Host "Successfully removed all log files of the current user." -ForegroundColor Green
        }
        catch {
            Write-Error "Failed to remove the current user's LOG files: $($_.Exception.Message)"
          }
    if (Test-Path -LiteralPath "C:\Programdata\chocolatey\" -PathType Container) {
		Write-Host "Removing Chocolatey LOG files..." -ForegroundColor Cyan
    try {
			rm "C:\ProgramData\chocolatey\logs\*" -Recurse -Force -ErrorAction SilentlyContinue
		Write-Host "Successfully removed Chocolatey LOG files." -ForegroundColor Green
    }
    catch {
        Write-Error "Failed to remove Chocolatey LOG files: $($_.Exception.Message)"
      }
    }
		
    if (Test-Path -LiteralPath "C:\ProgramData\Claude\" -PathType Container) {
		Write-Host "Removing Claude LOG files..." -ForegroundColor Cyan
    try {
			rm "C:\ProgramData\Claude\Logs\*" -Recurse -Force -ErrorAction SilentlyContinue
		Write-Host "Successfully removed Claude LOG files." -ForegroundColor Green
    } catch {
        Write-Error "Failed to remove Claude LOG files: $($_.Exception.Message)"
      }
    }

    if ((Test-Path -LiteralPath "C:\ProgramData\Hewlett-Packard\" -PathType Container) -or (Test-Path -LiteralPath "C:\ProgramData\Bromium\" -PathType Container) -or (Test-Path -LiteralPath "C:\ProgramData\HP\" -PathType Container) -or (Test-Path -LiteralPath "C:\Program Files (x86)\HP\" -PathType Container) {
		Write-Host "Removing HP LOG files..." -ForegroundColor Cyan
    try {
			rm "C:\ProgramData\Bromium\*" -Recurse -Force -ErrorAction SilentlyContinue
			rm "C:\ProgramData\Hewlett-Packard\HP Support Framework\Resources\Temp\Debug.log" -Force -ErrorAction SilentlyContinue

			$pathHPstreamLOG = "C:\ProgramData\Hewlett-Packard\StreamLog"
			Get-ChildItem -Path $pathHPstreamLOG\* -ErrorAction SilentlyContinue | ForEach-Object {
                    		Remove-Item $_.FullName -Recurse -Force -ErrorAction SilentlyContinue
			}
# a random comment
			$pathHPstreamLOG2 = "C:\ProgramData\HP\StreamLog"
			Get-ChildItem -Path $pathHPstreamLOG2\* -ErrorAction SilentlyContinue | ForEach-Object {
				Remove-Item $_.FullName -Recurse -Force -ErrorAction SilentlyContinue
			}
		
			rm "C:\ProgramData\HP\ExternalApps\Diagnostics\Logs\*" -Recurse -Force -ErrorAction SilentlyContinue
			rm "C:\ProgramData\HP\ExternalApps\TelemetryDataCollector\*" -Recurse -Force -ErrorAction SilentlyContinue # This will remove some telementry too data about the user.
			rm "C:\ProgramData\HP\smartatr.log" -Force -ErrorAction SilentlyContinue
			rm "C:\Program Files (x86)\HP\HP ICS\log\*" -Recurse -Force -ErrorAction SilentlyContinue
		Write-Host "Successfully removed HP LOG files." -ForegroundColor Green }
    catch {
        Write-Error "Failed to remove the HP log files: $($_.Exception.Message)"
      }
    }

    if (Test-Path -LiteralPath "C:\ProgramData\Intel\GCC" -PathType Container) {
	  Write-Host "Removing Intel Graphics Command Center LOGs..." -ForegroundColor Cyan
    try {
			Get-ChildItem -Path "C:\ProgramData\Intel\GCC" -Recurse -File -Force -ErrorAction SilentlyContinue | Where-Object Extension -in '.log', '.tmp' | Remove-Item -Force -ErrorAction SilentlyContinue
		Write-Host "Successfully removed Intel Graphics Command Center LOGs." -ForegroundColor Green }
    catch {
        Write-Error "Failed to remove the Intel Graphics Command Center LOGs: $($_.Exception.Message)"
      }
		}

    if (Test-Path -LiteralPath "C:\Program Files (x86)\Microsoft\" -PathType Container) {
		Write-Host "Removing Microsoft Edge & Copilot temporary files and LOG files..." -ForegroundColor Cyan
    try {
			rm "C:\ProgramData\Microsoft\EdgeUpdate\Log\*.log" -Recurse -Force -ErrorAction SilentlyContinue
			rm "C:\Program Files (x86)\Microsoft\Temp\*" -Recurse -Force -ErrorAction SilentlyContinue
		Write-Host "Successfully removed Microsoft Edge LOG files." -ForegroundColor Green
    } catch {
        Write-Error "Failed to remove Microsoft Edge and Copilot LOG and temporary files: $($_.Exception.Message)"
      }
    }
		
    if (Test-Path -LiteralPath "C:\Program Files (x86)\Mozilla Maintenance Service\" -PathType Container) {
		Write-Host "Removing Mozilla Maintenance service LOGs..." -ForegroundColor Cyan
    try {
			rm "C:\Program Files (x86)\Mozilla Maintenance Service\logs\*" -Recurse -Force -ErrorAction SilentlyContinue
		Write-Host "Successfully removed Mozilla Maintenance service LOGs." -ForegroundColor Green
    }
    catch {
        Write-Error "Failed to remove the Mozilla Maintenance service LOGs: $($_.Exception.Message)"
      }
    }
		
    if (Test-Path -LiteralPath "C:\ProgramData\Razer\" -PathType Container) {
		Write-Host "Removing Razer LOG files..." -ForegroundColor Cyan
    try {
      rm "C:\Program Files (x86)\Razer Chroma SDK\logs\*" -Recurse -Force -ErrorAction SilentlyContinue
      rm "C:\ProgramData\Razer\GameManager3\Logs\*" -Recurse -Force -ErrorAction SilentlyContinue
      rm "C:\ProgramData\Razer\Installer\Logs\*" -Recurse -Force -ErrorAction SilentlyContinue
      rm "C:\ProgramData\Razer\RazerAppEngine\Logs\*" -Recurse -Force -ErrorAction SilentlyContinue
      rm "C:\Program Files (x86)\Razer\Razer Services\GMS3\Log\*" -Recurse -Force -ErrorAction SilentlyContinue
      rm "C:\Program Files (x86)\Razer\ChromaBroadcast\logs\*" -Recurse -Force -ErrorAction SilentlyContinue
      rm "C:\Program Files (x86)\Razer\ChromaBroadcast\install.log" -Force -ErrorAction SilentlyContinue
      rm "C:\Program Files (x86)\Razer Chroma SDK\logs\*" -Recurse -Force -ErrorAction SilentlyContinue
      rm "C:\Program Files (x86)\Razer Chroma SDK\install.log" -Force -ErrorAction SilentlyContinue
		Write-Host "Successfully removed Razer LOG files." -ForegroundColor Green
    }
    catch {
        Write-Error "Failed to remove the Razer LOG files: $($_.Exception.Message)"
      }
    }

    if (Test-Path -LiteralPath "C:\Program Files (x86)\Steam\" -PathType Container) {
        Write-Host "Removing Steam LOG files..." -ForegroundColor Cyan
        try {
            rm "C:\Program Files (x86)\Steam\bin\cef\cef.win64\debug.log" -Force -ErrorAction SilentlyContinue
            Write-Host "Successfully removed all Steam LOG files." -ForegroundColor Green
          }
        catch {
            Write-Error "Failed to remove Steam LOG files: $($_.Exception.Message)"
          }
      }

    if (Test-Path -LiteralPath "C:\Program Files\AMD\" -PathType Container) {
        Write-Host "Removing AMD LOG files..." -ForegroundColor Cyan
        try {
        rm "C:\Program Files\AMD\*.log" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully removed AMD LOG files." -ForegroundColor Green
      }
      catch {
          Write-Error "Failed to remove the AMD LOG files: $($_.Exception.Message)"
        }
    }

    if (Test-Path -LiteralPath "C:\Program Files\Microsoft OneDrive\" -PathType Container) {
        Write-Host "Removing OneDrive LOG files..." -ForegroundColor Cyan
        try {
        rm "C:\Program Files\Microsoft OneDrive\setup\logs\*.log" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "Successfully removed OneDrive LOGs." -ForegroundColor Green
        }
        catch {
            Write-Error "Failed to remove OneDrive LOGs: $($_.Exception.Message)"
          }
        }
    
    $noLOGrm = [System.Collections.Generic.List[string]]@('Windows Security (Antivirus)', 'Windows Defender Firewall', 'Windows Defender Firewall with Advanced Security')
    Write-Host "[WARNING]: The following apps' LOG files can't be removed with this scirpt for security reasons:" -ForegroundColor Yellow
    echo $noLOGrm
    Write-Host ""
    Write-Host "Other third-party apps will be added later." -ForegroundColor Gray
    Write-Host ""
		Write-Host "Successfully removed LOG files." -ForegroundColor Green
	    }
            else {
                Write-Host "You cancelled removing LOG files." -ForegroundColor Yellow
            }
        
        if (Test-Path -LiteralPath "C:\Windows.old\" -PathType Container) {
        Write-Host "Would you like to delete your previous Windows install's junk files (Windows.old)? [y/N]" -ForegroundColor White
        $question4 = Read-Host ":"
            if ($question4 -match "y") {
		        Write-Host "Removing Windows.old..." -ForegroundColor Cyan
            try {
                rm "C:\Windows.old" -Recurse -Force -ErrorAction SilentlyContinue
                Write-Host "Successfully removed your previous Windows install's junk files (Windows.old)." -ForegroundColor Green
            }
            catch {
                Write-Error "Failed to remove Windows.old: $($_.Exception.Message)"
              }
            }
            else {
                Write-Host "You cancelled removing your previous Windows install's junk files (Windows.old)." -ForegroundColor Yellow
            }
          }
        
        if (Test-Path -LiteralPath "C:\Windows\System32\powercfg.exe" -PathType Leaf) {
        Write-Host "Would you like to turn off hibernation? [y/N]" -ForegroundColor White
        $question5 = Read-Host ":"
            if ($question5 -match "y") {
		        Write-Host "Turning off hibernation..." -ForegroundColor Cyan
                    try {
                    powercfg.exe -h off
                    }
                    catch {
                        Write-Error "Failed to run powercfg.exe -h off: $($_.Exception.Message)"
                      }
            }
            else {
                Write-Host "You cancelled turning hibernation off." -ForegroundColor Yellow
            }
          }
          else {
              Write-Host "[WARNING]: The script can't find C:\Windows\System32\powercfg.exe." -ForegroundColor Yellow
              Write-Host "Would you like to repair powercfg.exe, and all other corrupted system files? [Y/n]" -ForegroundColor White
              $question5_1 = Read-Host ":"
              if ($question5_1 -match "n") {
                Write-Host "You cancelled repairing powercfg.exe, and all other corrupted system files. Please do it mannually!" -ForegroundColor Yellow
              }
              else {
                Write-Host "Repairing corrupted system files..." -ForegroundColor Cyan
                if (Test-Path -LiteralPath "C:\Windows\System32\sfc.exe" -PathType Leaf) {
                  try {
                    sfc /scannow
                  }
                  catch {
                      Write-Error "Failed to run sfc /scannow: $($_.Exception.Message)"
                      Write-Host "It's recommended to reinstall Windows, because some of your system files from 'C:\Windows\System32\' is missing." -ForegroundColor Red
                    }
                }
                else {
                    Write-Error "Even 'C:\Windows\System32\sfc.exe' is missing, so it's recommended to reinstall Windows as soon as possible." 
                  }
              }
            }
        
        if ((Test-Path -LiteralPath "C:\Windows\System32\dism.exe" -PathType Leaf) -and (Test-Path -LiteralPath "C:\Windows\System32\Dism\" -PathType Container)) {
        Write-Host "Would you like to remove, all, old, not used Windows Update components, from WinSxS? (USE AT YOUR OWN RISK! If you use this, you can't go back to any previous updates!) [y/N]" -ForegroundColor White
        $question6 = Read-Host ":"
            if ($question6 -match "y") {
	        	  Write-Host "Starting Cleanup..." -ForegroundColor Cyan
              try {
                dism /Online /Cleanup-Image /StartComponentCleanup /ResetBase
              if ($LASTEXITCODE -in '0, 3010') {
                Write-Host "Successfully removed all, old, not used Windows Update components, from WinSxS." -ForegroundColor Green
              }
              else {
                Write-Error "Failed to use DISM. Last exit code:"
                Write-Host ""
                Write-Host "$LASTEXITCODE"
              }
              }
              catch {
                  Write-Error "Failed to run DISM: $($_.Exception.Message)"
                }
            }
            else {
                Write-Host "You cancelled removing all, old, not used Windows components, from WinSxS." -ForegroundColor Yellow
            }
        }
        else {
          Write-Error "The script can't find 'C:\Windows\System32\dism.exe' or 'C:\Windows\System32\Dism\'. "
          Write-Host "Would you like to repair dism.exe (and the Dism folder in System32 if corrupted too), and all other corrupted system files? [Y/n]" -ForegroundColor White
          $question6_1 = Read-Host ":"
          if ($question6_1 -match "n") {
            Write-Host "You cancelled repairing your corrupted system files. Please do it mannually!" -ForegroundColor Yellow
          }
          else {
              Write-Host "Repairing all corrupted system files..." -ForegroundColor Cyan
              if (Test-Path -LiteralPath "C:\Windows\System32\sfc.exe" -PathType Leaf) {
              try {
              sfc /scannow
              if ($LASTEXITCODE -eq '0') {
                  Write-Host "Successfully repaired all corrupted system files." -ForegroundColor Green
                }
              else {
                  Write-Error "Failed to run SFC: $LASTEXITCODE"
                }
              }
              catch {
                  Write-Error "Failed to run sfc /scannow."
                  Write-Host "It's recommended to reinstall Windows, because some of your system files from 'C:\Windows\System32\' are missing." -ForegroundColor Yellow
                }
              }
              else {
                  Write-Error "Even 'C:\Windows\System32\sfc.exe' is missing, so it's recommended to reinstall Windows as soon as possible."
                }
            }
        }

        if (Test-Path -LiteralPath "C:\ProgramData\NVIDIA Corporation\" -PathType Container) {
        Write-Host "Would you like to remove NVIDIA cache files, and NVIDIA temporary files? [y/N]" -ForegroundColor White
        Write-Host "(Some games may load a little bit slower.) (It will only delete files, that older than 15 days.)" -ForegroundColor Yellow
        $question7 = Read-Host ":"
            if ($question7 -match "y") {
                try {
                if (Test-Path "C:\ProgramData\NVIDIA Corporation\NV_Cache") {
                    Get-ChildItem -Path "C:\ProgramData\NVIDIA Corporation\NV_Cache" -Recurse -File | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-15) } | Remove-Item -Force -ErrorAction SilentlyContinue
                }
                if (Test-Path "C:\ProgramData\NVIDIA Corporation\Downloader") {
                    Get-ChildItem -Path "C:\ProgramData\NVIDIA Corporation\Downloader" -Recurse -File | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-15) } | Remove-Item -Force -ErrorAction SilentlyContinue
                }
                if (Test-Path "C:\ProgramData\NVIDIA Corporation\NVBackend") {
                    Get-ChildItem -Path "C:\ProgramData\NVIDIA Corporation\NVBackend" -Recurse -File | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-15) } | Remove-Item -Force -ErrorAction SilentlyContinue
                }
                if (Test-Path "C:\ProgramData\NVIDIA Corporation\Logs") {
                    Get-ChildItem -Path "C:\ProgramData\NVIDIA Corporation\Logs" -Recurse -File | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-15) } | Remove-Item -Force -ErrorAction SilentlyContinue
                }
                Write-Host "Successfully removed NVIDIA cache files, and NVIDIA temporary files." -ForegroundColor Green
            } catch {
                Write-Error "Failed to remove NVIDIA cache files and NVIDIA temporary files: $($_.Exception.Message)"
              }
            }
            else {
                Write-Host "You cancelled removing NVIDIA cache and temporary files." -ForegroundColor Yellow
            }
        }
        pause
    }
}

