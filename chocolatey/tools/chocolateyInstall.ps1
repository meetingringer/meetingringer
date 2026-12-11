$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = 'meetingringer'
  softwareName   = 'Meeting Ringer*'
  fileType       = 'msi'
  url64bit       = 'https://github.com/meetingringer/meetingringer/releases/download/v0.1.31/Meeting.Ringer_0.1.31_x64_en-US.msi'
  checksum64     = 'B27276ADAADBED6A9D6B20F91A6AEFC768BD187EE6BFC16DB93F4FDC7C8ED997'
  checksumType64 = 'sha256'
  silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\$($env:ChocolateyPackageName).$($env:ChocolateyPackageVersion).MsiInstall.log`""
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
