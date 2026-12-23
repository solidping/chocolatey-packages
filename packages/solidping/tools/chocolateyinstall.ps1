$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.77.0/solidping-windows-amd64.zip'
  checksum64     = '3a1a23a1c6aad0f0cb2c3430ae1ab1ff3cce0f5c29332b060f726127b18528a8'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
