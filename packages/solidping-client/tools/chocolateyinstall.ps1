$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.77.0/sp-windows-amd64.zip'
  checksum64     = 'f5f83c304dc84c5088df4392cec3f336e157a15d42a2593dbf9c10b231da8b56'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
