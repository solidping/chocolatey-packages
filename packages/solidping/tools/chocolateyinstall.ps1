$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.80.0/solidping-windows-amd64.zip'
  checksum64     = 'a7d1161335fa168f378eae16ec506d417758883044c84ff1ec89a64e789faa04'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
