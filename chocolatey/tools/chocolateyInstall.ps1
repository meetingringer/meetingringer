$ErrorActionPreference = 'Stop'

$packageArgs = @{
  packageName    = 'meetingringer'
  softwareName   = 'Meeting Ringer*'
  fileType       = 'msi'
  url64bit       = 'https://github.com/meetingringer/meetingringer/releases/download/v0.1.30/Meeting.Ringer_0.1.30_x64_en-US.msi'
  checksum64     = '824C815C1F2FCDF0815F2C26764D9F8BD06E743DD38301F10895D210DE04E723'
  checksumType64 = 'sha256'
  silentArgs     = "/qn /norestart /l*v `"$($env:TEMP)\$($env:ChocolateyPackageName).$($env:ChocolateyPackageVersion).MsiInstall.log`""
  validExitCodes = @(0, 3010, 1641)
}

Install-ChocolateyPackage @packageArgs
