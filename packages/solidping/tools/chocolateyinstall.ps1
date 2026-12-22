$ErrorActionPreference = 'Stop'

$toolsDir = "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"

$packageArgs = @{
  packageName    = $env:ChocolateyPackageName
  unzipLocation  = $toolsDir
  url64bit       = 'https://github.com/solidping/solidping/releases/download/v0.73.0/solidping-windows-amd64.zip'
  checksum64     = '82e3e3ec81e872ae8c0a1101ea219b3b34f46c7ea55baafb44d8158d276f187c'
  checksumType64 = 'sha256'
}

Install-ChocolateyZipPackage @packageArgs
