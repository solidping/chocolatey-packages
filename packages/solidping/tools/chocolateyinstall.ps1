$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.78.1/solidping-windows-amd64.zip'
  checksum64     = '866b7635d914343239169f203043aaf59a71e7cf3fde21c74c1f9541aef29e42'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
