$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.81.0/sp-windows-amd64.zip'
  checksum64     = 'dcb9675d00becea32c0ff902ae344fbc5b95ed6018c4fd9cb499820c27c5ee4a'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
