$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.78.0/sp-windows-amd64.zip'
  checksum64     = '4f94d0e1e21a3550acbb577a72d6073667400b5ea51cdbfd6b7f25af3ed73cdd'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
